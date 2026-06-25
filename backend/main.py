from fastapi import FastAPI, Depends, HTTPException, status, UploadFile, File
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy.orm import Session
import uuid
from datetime import datetime

import models, schemas, database
import ai_pipeline

# Create tables
models.Base.metadata.create_all(bind=database.engine)

app = FastAPI(title="TailorFlow API", version="1.0.0")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/")
def read_root():
    return {"message": "Welcome to TailorFlow API Phase 1"}

@app.get("/health")
def health_check():
    return {"status": "ok"}

def get_db():
    db = database.SessionLocal()
    try:
        yield db
    finally:
        db.close()

# --- Auth Endpoints ---

@app.post("/api/v1/auth/register", response_model=schemas.UserResponse)
def register_user(user: schemas.UserCreate, db: Session = Depends(get_db)):
    # Hash password in a real app
    db_user = models.User(email=user.email, password_hash=user.password, role=user.role)
    db.add(db_user)
    db.commit()
    db.refresh(db_user)
    return db_user

@app.post("/api/v1/auth/login")
def login(user: schemas.UserCreate, db: Session = Depends(get_db)):
    # Check password and generate JWT in a real app
    db_user = db.query(models.User).filter(models.User.email == user.email).first()
    if not db_user or db_user.password_hash != user.password:
        raise HTTPException(status_code=400, detail="Incorrect email or password")
    return {"access_token": "mock-jwt-token-for-mvp", "token_type": "bearer"}

# --- Customer Endpoints ---

@app.post("/api/v1/customers/", response_model=schemas.CustomerResponse)
def create_customer(customer: schemas.CustomerCreate, db: Session = Depends(get_db)):
    unique_id = f"CUST-{str(uuid.uuid4())[:6].upper()}"
    db_customer = models.Customer(**customer.dict(), unique_id=unique_id)
    db.add(db_customer)
    db.commit()
    db.refresh(db_customer)
    return db_customer

@app.get("/api/v1/customers/", response_model=list[schemas.CustomerResponse])
def get_customers(skip: int = 0, limit: int = 100, db: Session = Depends(get_db)):
    customers = db.query(models.Customer).offset(skip).limit(limit).all()
    return customers

# --- Measurement Endpoints ---

@app.post("/api/v1/measurements/", response_model=schemas.MeasurementResponse)
def create_measurement(measurement: schemas.MeasurementCreate, db: Session = Depends(get_db)):
    db_measurement = models.Measurement(**measurement.dict(), verification_status="Approved")
    db.add(db_measurement)
    db.commit()
    db.refresh(db_measurement)
    return db_measurement

@app.get("/api/v1/measurements/customer/{customer_id}", response_model=list[schemas.MeasurementResponse])
def get_customer_measurements(customer_id: str, db: Session = Depends(get_db)):
    return db.query(models.Measurement).filter(models.Measurement.customer_id == customer_id).all()

# --- Order & Payment Endpoints ---

@app.post("/api/v1/orders/", response_model=schemas.OrderResponse)
def create_order(order: schemas.OrderCreate, db: Session = Depends(get_db)):
    db_order = models.Order(**order.dict())
    db.add(db_order)
    db.commit()
    db.refresh(db_order)
    return db_order

@app.put("/api/v1/orders/{order_id}/status")
def update_order_status(order_id: str, status: str, db: Session = Depends(get_db)):
    db_order = db.query(models.Order).filter(models.Order.id == order_id).first()
    if not db_order:
        raise HTTPException(status_code=404, detail="Order not found")
    db_order.status = status
    db.commit()
    return {"status": "success", "new_status": status}

# --- AI Integration Endpoints ---

@app.post("/api/v1/measurements/ai/process")
async def process_ai_scan(
    front: UploadFile = File(...),
    back: UploadFile = File(...),
    left: UploadFile = File(...),
    right: UploadFile = File(...)
):
    try:
        # Read the byte streams from the uploaded files
        image_bytes = {
            "front": await front.read(),
            "back": await back.read(),
            "left": await left.read(),
            "right": await right.read()
        }
        
        # Pass to the MediaPipe ML pipeline
        measurements = ai_pipeline.process_images_for_measurements(image_bytes)
        
        return {"status": "success", "measurements": measurements}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
