from sqlalchemy import Column, BigInteger, String, DateTime
from app.core.database import Base

class Factory(Base):
    __tablename__ = "factory"

    factory_id = Column(BigInteger, primary_key=True, index=True)
    factory_name = Column(String(255), unique=True, nullable=False)
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
