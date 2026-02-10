from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session
from datetime import datetime
from typing import Optional

from app.core.database import get_db
from app.models.province import Province
from app.schemas.province import ProvinceCreate
from fastapi import Depends
from app.core.security import admin_required

router = APIRouter(prefix="/province", tags=["Province"])


@router.post("/", status_code=201)
def create_province(payload: ProvinceCreate, db: Session = Depends(get_db)):
    existing = db.query(Province).filter(Province.province == payload.province).first()
    if existing:
        raise HTTPException(status_code=400, detail="Province already exists")

    province = Province(
        province=payload.province,
        created_at=datetime.utcnow(),
        updated_at=datetime.utcnow()
    )
    db.add(province)
    db.commit()
    return payload


@router.get("/", response_model=dict)
def get_provinces(
    page: int = Query(1, ge=1),
    size: int = Query(50, ge=1, le=100),
    sort_by: Optional[str] = Query(None, pattern="^(province|created_at)$"),
    sort_order: Optional[str] = Query("asc", pattern="^(asc|desc)$"),
    search: Optional[str] = Query(None),
    db: Session = Depends(get_db)
):
    query = db.query(Province)

    if search:
        query = query.filter(Province.province.ilike(f"%{search}%"))

    if sort_by:
        column = getattr(Province, sort_by)
        query = query.order_by(
            column.asc() if sort_order == "asc" else column.desc()
        )

    total = query.count()
    provinces = query.offset((page - 1) * size).limit(size).all()

    items = [
        {
            "id": p.province_id,
            "province": p.province,
            "created_at": p.created_at.strftime('%Y-%m-%d %H:%M:%S')
        }
        for p in provinces
    ]

    return {
        "total": total,
        "size": size,
        "pages": (total // size) + (1 if total % size else 0),
        "items": items
    }


@router.delete("/{province}", response_model=dict)
def delete_province(province: str, db: Session = Depends(get_db)):
    record = db.query(Province).filter(Province.province == province).first()
    if not record:
        raise HTTPException(status_code=404, detail="Province not found")

    db.delete(record)
    db.commit()
    return {"message": "Province deleted successfully"}
