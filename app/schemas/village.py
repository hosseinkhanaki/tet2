from pydantic import BaseModel

class VillageCreate(BaseModel):
    village: str
    city_id: int

    class Config:
        orm_mode = True


class VillageResponse(BaseModel):
    id: int
    village: str
    city_id: int
    created_at: str

    class Config:
        orm_mode = True
