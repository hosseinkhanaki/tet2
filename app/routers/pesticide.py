from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session
from datetime import datetime
from typing import Optional

from app.core.database import get_db
from app.models.pesticide import Pesticide
from app.models.measure_unit import MeasureUnit
from app.schemas.pesticide import PesticideCreate
from fastapi import Depends
from app.core.security import admin_required

router = APIRouter(prefix="/pesticide", tags=["Pesticide"])


@router.post("/", status_code=201)
def create_pesticide(payload: PesticideCreate, db: Session = Depends(get_db)):
    unit = db.query(MeasureUnit).filter(
        MeasureUnit.measure_unit_id == payload.measure_unit_id
    ).first()
    if not unit:
        raise HTTPException(status_code=400, detail="Invalid measure_unit_id")

    existing = db.query(Pesticide).filter(
        Pesticide.pesticide_name == payload.pesticide_name,
        Pesticide.measure_unit_id == payload.measure_unit_id
    ).first()
    if existing:
        raise HTTPException(
            status_code=400,
            detail="Pesticide already exists with this measure unit"
        )

    pesticide = Pesticide(
        pesticide_name=payload.pesticide_name,
        measure_unit_id=payload.measure_unit_id,
        created_at=datetime.utcnow(),
        updated_at=datetime.utcnow()
    )
    db.add(pesticide)
    db.commit()
    return payload


@router.get("/", response_model=dict)
def get_pesticides(
    page: int = Query(1, ge=1),
    size: int = Query(50, ge=1, le=100),
    sort_by: Optional[str] = Query(None, pattern="^(pesticide_name|created_at)$"),
    sort_order: Optional[str] = Query("asc", pattern="^(asc|desc)$"),
    search: Optional[str] = Query(None),
    measure_unit_id: Optional[int] = Query(None),
    db: Session = Depends(get_db)
):
    query = db.query(Pesticide)

    if search:
        query = query.filter(Pesticide.pesticide_name.ilike(f"%{search}%"))

    if measure_unit_id:
        query = query.filter(Pesticide.measure_unit_id == measure_unit_id)

    if sort_by:
        column = getattr(Pesticide, sort_by)
        query = query.order_by(
            column.asc() if sort_order == "asc" else column.desc()
        )

    total = query.count()
    pesticides = query.offset((page - 1) * size).limit(size).all()

    items = [
        {
            "id": p.pesticide_id,
            "pesticide_name": p.pesticide_name,
            "measure_unit_id": p.measure_unit_id,
            "created_at": p.created_at.strftime('%Y-%m-%d %H:%M:%S')
        }
        for p in pesticides
    ]

    return {
        "total": total,
        "size": size,
        "pages": (total // size) + (1 if total % size else 0),
        "items": items
    }


@router.delete("/{pesticide_name}", response_model=dict)
def delete_pesticide(pesticide_name: str, db: Session = Depends(get_db)):
    record = db.query(Pesticide).filter(
        Pesticide.pesticide_name == pesticide_name
    ).first()
    if not record:
        raise HTTPException(status_code=404, detail="Pesticide not found")

    db.delete(record)
    db.commit()
    return {"message": "Pesticide deleted successfully"}
