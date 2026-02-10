from pydantic import BaseModel

class ProvinceCreate(BaseModel):
    province: str

    class Config:
        orm_mode = True


class ProvinceResponse(BaseModel):
    id: int
    province: str
    created_at: str

    class Config:
        orm_mode = True
