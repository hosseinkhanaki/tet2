from fastapi import APIRouter, Depends, HTTPException, status, Query
from sqlalchemy.orm import Session
from datetime import datetime
from typing import Optional

from app.core.database import get_db
from app.models.user import User
from app.models.role import Role
from app.schemas.user import AdminCreateUser, UserResponse
from fastapi import Depends
from app.core.security import admin_required

router = APIRouter(prefix="/users", tags=["Users"])


@router.post("/admin/", status_code=status.HTTP_201_CREATED, response_model=str)
def admin_create_user(payload: AdminCreateUser, db: Session = Depends(get_db)):
    role = db.query(Role).filter(Role.role_id == payload.role_id).first()
    if not role:
        raise HTTPException(status_code=400, detail="Invalid role_id")

    existing_user = db.query(User).filter(User.username == payload.username).first()
    if existing_user:
        raise HTTPException(status_code=400, detail="Username already exists")

    user = User(
        username=payload.username,
        password=payload.password,
        fullname=payload.fullname,
        email=payload.email,
        disabled=payload.disabled,
        role_id=payload.role_id,
        phone_number=payload.phone_number,
        created_at=datetime.utcnow(),
        updated_at=datetime.utcnow(),
    )
    db.add(user)
    db.commit()
    db.refresh(user)
    return "User created successfully"


@router.get("/{user_id}", response_model=UserResponse)
def get_user(user_id: int, db: Session = Depends(get_db)):
    user = db.query(User).filter(User.user_id == user_id).first()
    if not user:
        raise HTTPException(status_code=404, detail="User not found")

    user.created_at = user.created_at.strftime('%Y-%m-%d %H:%M:%S')
    user.updated_at = user.updated_at.strftime('%Y-%m-%d %H:%M:%S')
    return user


@router.put("/{user_id}", response_model=UserResponse)
def update_user(user_id: int, payload: AdminCreateUser, db: Session = Depends(get_db)):
    user = db.query(User).filter(User.user_id == user_id).first()
    if not user:
        raise HTTPException(status_code=404, detail="User not found")

    user.username = payload.username
    user.password = payload.password
    user.fullname = payload.fullname
    user.email = payload.email
    user.phone_number = payload.phone_number
    user.role_id = payload.role_id
    user.disabled = payload.disabled
    user.updated_at = datetime.utcnow()

    user.updated_at = user.updated_at.strftime('%Y-%m-%d %H:%M:%S')

    db.commit()
    db.refresh(user)
    return user


def _dt_to_str(v):
    if v is None:
        return None
    if isinstance(v, datetime):
        return v.strftime('%Y-%m-%d %H:%M:%S')
    return str(v)

@router.get("/", response_model=dict)
def get_users(
    page: int = Query(1, ge=1),
    size: int = Query(50, ge=1, le=100),
    sort_by: Optional[str] = Query(None, pattern="^(username|created_at|updated_at)$"),
    sort_order: Optional[str] = Query("asc", pattern="^(asc|desc)$"),
    search: Optional[str] = Query(None),
    db: Session = Depends(get_db)
):
    query = db.query(User)

    if search:
        query = query.filter(
            (User.username.ilike(f"%{search}%")) | (User.email.ilike(f"%{search}%"))
        )

    if sort_by:
        col = getattr(User, sort_by)
        query = query.order_by(col.asc() if sort_order == "asc" else col.desc())

    total = query.count()
    users = query.offset((page - 1) * size).limit(size).all()

    items = [
        {
            "user_id": u.user_id,
            "username": u.username,
            "fullname": u.fullname,
            "email": u.email,
            "phone_number": u.phone_number,
            "role_id": u.role_id,
            "disabled": u.disabled,
            "created_at": _dt_to_str(u.created_at),
            "updated_at": _dt_to_str(u.updated_at),
        }
        for u in users
    ]

    return {
        "total": total,
        "size": size,
        "pages": (total // size) + (1 if total % size > 0 else 0),
        "items": items
    }