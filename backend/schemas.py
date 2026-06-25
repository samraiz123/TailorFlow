from pydantic import BaseModel
from typing import Optional, List, Dict, Any
from datetime import datetime

# --- User Schemas ---
class UserBase(BaseModel):
    email: str
    role: str = "Tailor"

class UserCreate(UserBase):
    password: str

class UserResponse(UserBase):
    id: str
    is_active: bool
    created_at: datetime

    class Config:
        orm_mode = True

# --- Customer Schemas ---
class CustomerBase(BaseModel):
    name: str
    phone: str
    preferences: Optional[str] = None
    notes: Optional[str] = None

class CustomerCreate(CustomerBase):
    pass

class CustomerResponse(CustomerBase):
    id: str
    unique_id: str
    created_at: datetime

    class Config:
        orm_mode = True

# --- Measurement Schemas ---
class MeasurementBase(BaseModel):
    type: str = "Manual"
    category: str
    measurements: Dict[str, Any]

class MeasurementCreate(MeasurementBase):
    customer_id: str

class MeasurementResponse(MeasurementBase):
    id: str
    customer_id: str
    ai_confidence: Optional[Dict[str, Any]] = None
    verification_status: str
    created_at: datetime

    class Config:
        orm_mode = True

# --- Order Schemas ---
class OrderBase(BaseModel):
    status: str = "Pending"
    expected_delivery: Optional[datetime] = None
    total_amount: float = 0.0

class OrderCreate(OrderBase):
    customer_id: str
    measurement_id: Optional[str] = None
    assigned_workforce_id: Optional[str] = None

class OrderResponse(OrderBase):
    id: str
    customer_id: str
    measurement_id: Optional[str] = None
    assigned_workforce_id: Optional[str] = None

    class Config:
        orm_mode = True
