from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session
from datetime import datetime
from typing import Optional

from app.core.database import get_db
from app.models.measure_unit import MeasureUnit
from app.schemas.measure_unit import MeasureUnitCreate
from fastapi import Depends
from app.core.security import admin_required

router = APIRouter(prefix="/measure-unit", tags=["MeasureUnit"])


@router.post("/", status_code=201)
def create_measure_unit(payload: MeasureUnitCreate, db: Session = Depends(get_db)):
    existing = db.query(MeasureUnit).filter(
        MeasureUnit.unit_name == payload.unit_name
    ).first()
    if existing:
        raise HTTPException(status_code=400, detail="Measure unit already exists")

    unit = MeasureUnit(
        unit_name=payload.unit_name,
        created_at=datetime.utcnow(),
        updated_at=datetime.utcnow()
    )
    db.add(unit)
    db.commit()
    return payload


@router.get("/", response_model=dict)
def get_measure_units(
    page: int = Query(1, ge=1),
    size: int = Query(50, ge=1, le=100),
    sort_by: Optional[str] = Query(None, pattern="^(unit_name|created_at)$"),
    sort_order: Optional[str] = Query("asc", pattern="^(asc|desc)$"),
    search: Optional[str] = Query(None),
    db: Session = Depends(get_db)
):
    query = db.query(MeasureUnit)

    if search:
        query = query.filter(MeasureUnit.unit_name.ilike(f"%{search}%"))

    if sort_by:
        column = getattr(MeasureUnit, sort_by)
        query = query.order_by(
            column.asc() if sort_order == "asc" else column.desc()
        )

    total = query.count()
    units = query.offset((page - 1) * size).limit(size).all()

    items = [
        {
            "id": u.measure_unit_id,
            "unit_name": u.unit_name,
            "created_at": u.created_at.strftime('%Y-%m-%d %H:%M:%S')
        }
        for u in units
    ]

    return {
        "total": total,
        "size": size,
        "pages": (total // size) + (1 if total % size else 0),
        "items": items
    }


@router.delete("/{unit_name}", response_model=dict)
def delete_measure_unit(unit_name: str, db: Session = Depends(get_db)):
    record = db.query(MeasureUnit).filter(
        MeasureUnit.unit_name == unit_name
    ).first()
    if not record:
        raise HTTPException(status_code=404, detail="Measure unit not found")

    db.delete(record)
    db.commit()
    return {"message": "Measure unit deleted successfully"}
