from sqlalchemy import Column, BigInteger, String, DateTime, ForeignKey
from app.core.database import Base

class Pesticide(Base):
    __tablename__ = "pesticide"

    pesticide_id = Column(BigInteger, primary_key=True, index=True)
    pesticide_name = Column(String(255), nullable=False)
    measure_unit_id = Column(
        BigInteger,
        ForeignKey("measure_unit.measure_unit_id"),
        nullable=False
    )
    created_at = Column(DateTime, nullable=True)
    updated_at = Column(DateTime, nullable=True)
