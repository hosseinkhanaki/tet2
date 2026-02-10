from pydantic import BaseModel, EmailStr

class AdminCreateUser(BaseModel):
    username: str
    password: str
    fullname: str
    email: EmailStr
    disabled: bool = False
    role_id: int
    phone_number: str

    class Config:
        orm_mode = True


class UserResponse(BaseModel):
    user_id: int
    username: str
    fullname: str
    email: str
    phone_number: str
    role_id: int
    disabled: bool
    created_at: str
    updated_at: str

    class Config:
        orm_mode = True
