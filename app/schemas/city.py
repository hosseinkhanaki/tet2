from pydantic import BaseModel

class CityCreate(BaseModel):
    city: str
    province_id: int

    class Config:
        orm_mode = True


class CityResponse(BaseModel):
    id: int
    city: str
    province_id: int
    created_at: str

    class Config:
        orm_mode = True
