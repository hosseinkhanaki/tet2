from sqlalchemy import Column, BigInteger, String, DateTime, ForeignKey
from app.core.database import Base

class City(Base):
    __tablename__ = "city"

    city_id = Column(BigInteger, primary_key=True, index=True)
    city = Column(String(255), nullable=False)
    province_id = Column(BigInteger, ForeignKey("province.province_id"), nullable=False)
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
