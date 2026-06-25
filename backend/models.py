from sqlalchemy import Boolean, Column, ForeignKey, Integer, String, Float, DateTime, Text, JSON
from sqlalchemy.orm import relationship
import datetime
import uuid

from database import Base

def generate_uuid():
    return str(uuid.uuid4())

class User(Base):
    __tablename__ = "users"

    id = Column(String, primary_key=True, index=True, default=generate_uuid)
    email = Column(String, unique=True, index=True)
    password_hash = Column(String)
    role = Column(String, default="Tailor") # Admin, Manager, Tailor, Receptionist, Cashier
    is_active = Column(Boolean, default=True)
    created_at = Column(DateTime, default=datetime.datetime.utcnow)

    workforce = relationship("Workforce", back_populates="user", uselist=False)

class Customer(Base):
    __tablename__ = "customers"

    id = Column(String, primary_key=True, index=True, default=generate_uuid)
    unique_id = Column(String, unique=True, index=True)
    name = Column(String, index=True)
    phone = Column(String, index=True)
    preferences = Column(Text, nullable=True)
    notes = Column(Text, nullable=True)
    created_at = Column(DateTime, default=datetime.datetime.utcnow)

    measurements = relationship("Measurement", back_populates="customer")
    orders = relationship("Order", back_populates="customer")

class Measurement(Base):
    __tablename__ = "measurements"

    id = Column(String, primary_key=True, index=True, default=generate_uuid)
    customer_id = Column(String, ForeignKey("customers.id"))
    type = Column(String) # Manual, AI
    category = Column(String) # Shalwar Kameez, Suit, etc.
    measurements = Column(JSON) # Key-value pairs of body dimensions
    ai_confidence = Column(JSON, nullable=True) # Confidence scores if AI generated
    verification_status = Column(String, default="Pending") # Pending, Approved, Rejected
    created_at = Column(DateTime, default=datetime.datetime.utcnow)

    customer = relationship("Customer", back_populates="measurements")
    orders = relationship("Order", back_populates="measurement")

class Order(Base):
    __tablename__ = "orders"

    id = Column(String, primary_key=True, index=True, default=generate_uuid)
    customer_id = Column(String, ForeignKey("customers.id"))
    measurement_id = Column(String, ForeignKey("measurements.id"), nullable=True)
    assigned_workforce_id = Column(String, ForeignKey("workforce.id"), nullable=True)
    status = Column(String, default="Pending") # Pending, Cutting, Stitching, Ready, Delivered
    expected_delivery = Column(DateTime, nullable=True)
    total_amount = Column(Float, default=0.0)

    customer = relationship("Customer", back_populates="orders")
    measurement = relationship("Measurement", back_populates="orders")
    workforce = relationship("Workforce", back_populates="orders")
    payments = relationship("Payment", back_populates="order")

class Workforce(Base):
    __tablename__ = "workforce"

    id = Column(String, primary_key=True, index=True, default=generate_uuid)
    user_id = Column(String, ForeignKey("users.id"))
    name = Column(String)
    role = Column(String) # Cutter, Stitcher, Master
    current_workload = Column(Integer, default=0)
    performance_score = Column(Float, default=10.0)

    user = relationship("User", back_populates="workforce")
    orders = relationship("Order", back_populates="workforce")

class Payment(Base):
    __tablename__ = "payments"

    id = Column(String, primary_key=True, index=True, default=generate_uuid)
    order_id = Column(String, ForeignKey("orders.id"))
    amount = Column(Float)
    status = Column(String) # Paid, Partially Paid, Unpaid
    payment_date = Column(DateTime, default=datetime.datetime.utcnow)

    order = relationship("Order", back_populates="payments")
