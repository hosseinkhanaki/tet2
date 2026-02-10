from pydantic import BaseModel

class FactoryCreate(BaseModel):
    factory_name: str

    class Config:
        orm_mode = True


class FactoryResponse(BaseModel):
    id: int
    factory_name: str
    created_at: str

    class Config:
        orm_mode = True
