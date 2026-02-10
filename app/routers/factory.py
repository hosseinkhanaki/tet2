from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session
from datetime import datetime
from typing import Optional

from app.core.database import get_db
from app.models.factory import Factory
from app.schemas.factory import FactoryCreate
from fastapi import Depends
from app.core.security import admin_required

router = APIRouter(prefix="/factory", tags=["Factory"])


@router.post("/", status_code=201)
def create_factory(payload: FactoryCreate, db: Session = Depends(get_db)):
    existing = db.query(Factory).filter(
        Factory.factory_name == payload.factory_name
    ).first()
    if existing:
        raise HTTPException(status_code=400, detail="Factory already exists")

    factory = Factory(
        factory_name=payload.factory_name,
        created_at=datetime.utcnow(),
        updated_at=datetime.utcnow()
    )
    db.add(factory)
    db.commit()
    return payload


@router.get("/", response_model=dict)
def get_factories(
    page: int = Query(1, ge=1),
    size: int = Query(50, ge=1, le=100),
    sort_by: Optional[str] = Query(None, pattern="^(factory_name|created_at)$"),
    sort_order: Optional[str] = Query("asc", pattern="^(asc|desc)$"),
    search: Optional[str] = Query(None),
    db: Session = Depends(get_db)
):
    query = db.query(Factory)

    if search:
        query = query.filter(Factory.factory_name.ilike(f"%{search}%"))

    if sort_by:
        column = getattr(Factory, sort_by)
        query = query.order_by(
            column.asc() if sort_order == "asc" else column.desc()
        )

    total = query.count()
    factories = query.offset((page - 1) * size).limit(size).all()

    items = [
        {
            "id": f.factory_id,
            "factory_name": f.factory_name,
            "created_at": f.created_at.strftime('%Y-%m-%d %H:%M:%S')
        }
        for f in factories
    ]

    return {
        "total": total,
        "size": size,
        "pages": (total // size) + (1 if total % size else 0),
        "items": items
    }


@router.delete("/{factory_name}", response_model=dict)
def delete_factory(factory_name: str, db: Session = Depends(get_db)):
    record = db.query(Factory).filter(
        Factory.factory_name == factory_name
    ).first()
    if not record:
        raise HTTPException(status_code=404, detail="Factory not found")

    db.delete(record)
    db.commit()
    return {"message": "Factory deleted successfully"}
