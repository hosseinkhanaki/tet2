from sqlalchemy import Column, BigInteger, String, DateTime, ForeignKey
from app.core.database import Base

class Village(Base):
    __tablename__ = "village"

    village_id = Column(BigInteger, primary_key=True, index=True)
    village = Column(String(255), nullable=False)
    city_id = Column(BigInteger, ForeignKey("city.city_id"), nullable=False)
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
