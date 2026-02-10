from sqlalchemy import Column, BigInteger, String, DateTime
from app.core.database import Base

class Province(Base):
    __tablename__ = "province"

    province_id = Column(BigInteger, primary_key=True, index=True)
    province = Column(String(255), unique=True, nullable=False)
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
