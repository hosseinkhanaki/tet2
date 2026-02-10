from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session
from datetime import datetime
from typing import Optional

from app.core.database import get_db
from app.models.city import City
from app.models.province import Province
from app.schemas.city import CityCreate
from fastapi import Depends
from app.core.security import admin_required

router = APIRouter(prefix="/city", tags=["City"],dependencies=[Depends(admin_required)])


@router.post("/", status_code=201)
def create_city(payload: CityCreate, db: Session = Depends(get_db)):
    province = db.query(Province).filter(
        Province.province_id == payload.province_id
    ).first()
    if not province:
        raise HTTPException(status_code=400, detail="Invalid province_id")

    existing = db.query(City).filter(
        City.city == payload.city,
        City.province_id == payload.province_id
    ).first()
    if existing:
        raise HTTPException(status_code=400, detail="City already exists in this province")

    city = City(
        city=payload.city,
        province_id=payload.province_id,
        created_at=datetime.utcnow(),
        updated_at=datetime.utcnow()
    )
    db.add(city)
    db.commit()
    return payload


@router.get("/", response_model=dict)
def get_cities(
    page: int = Query(1, ge=1),
    size: int = Query(50, ge=1, le=100),
    sort_by: Optional[str] = Query(None, pattern="^(city|created_at)$"),
    sort_order: Optional[str] = Query("asc", pattern="^(asc|desc)$"),
    search: Optional[str] = Query(None),
    province_id: Optional[int] = Query(None),
    db: Session = Depends(get_db)
):
    query = db.query(City)

    if search:
        query = query.filter(City.city.ilike(f"%{search}%"))

    if province_id:
        query = query.filter(City.province_id == province_id)

    if sort_by:
        column = getattr(City, sort_by)
        query = query.order_by(
            column.asc() if sort_order == "asc" else column.desc()
        )

    total = query.count()
    cities = query.offset((page - 1) * size).limit(size).all()

    items = [
        {
            "id": c.city_id,
            "city": c.city,
            "province_id": c.province_id,
            "created_at": c.created_at.strftime('%Y-%m-%d %H:%M:%S')
        }
        for c in cities
    ]

    return {
        "total": total,
        "size": size,
        "pages": (total // size) + (1 if total % size else 0),
        "items": items
    }


@router.delete("/{city}", response_model=dict)
def delete_city(city: str, db: Session = Depends(get_db)):
    record = db.query(City).filter(City.city == city).first()
    if not record:
        raise HTTPException(status_code=404, detail="City not found")

    db.delete(record)
    db.commit()
    return {"message": "City deleted successfully"}
