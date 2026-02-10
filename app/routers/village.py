from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session
from datetime import datetime
from typing import Optional

from app.core.database import get_db
from app.models.village import Village
from app.models.city import City
from app.schemas.village import VillageCreate
from fastapi import Depends
from app.core.security import admin_required

router = APIRouter(prefix="/village", tags=["Village"])


@router.post("/", status_code=201)
def create_village(payload: VillageCreate, db: Session = Depends(get_db)):
    city = db.query(City).filter(City.city_id == payload.city_id).first()
    if not city:
        raise HTTPException(status_code=400, detail="Invalid city_id")

    existing = db.query(Village).filter(
        Village.village == payload.village,
        Village.city_id == payload.city_id
    ).first()
    if existing:
        raise HTTPException(status_code=400, detail="Village already exists in this city")

    village = Village(
        village=payload.village,
        city_id=payload.city_id,
        created_at=datetime.utcnow(),
        updated_at=datetime.utcnow()
    )
    db.add(village)
    db.commit()
    return payload


@router.get("/", response_model=dict)
def get_villages(
    page: int = Query(1, ge=1),
    size: int = Query(50, ge=1, le=100),
    sort_by: Optional[str] = Query(None, pattern="^(village|created_at)$"),
    sort_order: Optional[str] = Query("asc", pattern="^(asc|desc)$"),
    search: Optional[str] = Query(None),
    city_id: Optional[int] = Query(None),
    db: Session = Depends(get_db)
):
    query = db.query(Village)

    if search:
        query = query.filter(Village.village.ilike(f"%{search}%"))

    if city_id:
        query = query.filter(Village.city_id == city_id)

    if sort_by:
        column = getattr(Village, sort_by)
        query = query.order_by(
            column.asc() if sort_order == "asc" else column.desc()
        )

    total = query.count()
    villages = query.offset((page - 1) * size).limit(size).all()

    items = [
        {
            "id": v.village_id,
            "village": v.village,
            "city_id": v.city_id,
            "created_at": v.created_at.strftime('%Y-%m-%d %H:%M:%S')
        }
        for v in villages
    ]

    return {
        "total": total,
        "size": size,
        "pages": (total // size) + (1 if total % size else 0),
        "items": items
    }


@router.delete("/{village}", response_model=dict)
def delete_village(village: str, db: Session = Depends(get_db)):
    record = db.query(Village).filter(Village.village == village).first()
    if not record:
        raise HTTPException(status_code=404, detail="Village not found")

    db.delete(record)
    db.commit()
    return {"message": "Village deleted successfully"}
