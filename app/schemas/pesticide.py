from pydantic import BaseModel

class PesticideCreate(BaseModel):
    pesticide_name: str
    measure_unit_id: int

    class Config:
        orm_mode = True


class PesticideResponse(BaseModel):
    id: int
    pesticide_name: str
    measure_unit_id: int
    created_at: str

    class Config:
        orm_mode = True
