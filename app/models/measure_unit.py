from sqlalchemy import Column, BigInteger, String, DateTime
from app.core.database import Base

class MeasureUnit(Base):
    __tablename__ = "measure_unit"

    measure_unit_id = Column(BigInteger, primary_key=True, index=True)
    unit_name = Column(String(255), unique=True, nullable=False)
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
