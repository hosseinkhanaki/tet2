from pydantic import BaseModel

class MeasureUnitCreate(BaseModel):
    unit_name: str

    class Config:
        orm_mode = True


class MeasureUnitResponse(BaseModel):
    id: int
    unit_name: str
    created_at: str

    class Config:
        orm_mode = True
