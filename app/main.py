from fastapi import FastAPI

from app.routers.users import router as users_router
from app.routers.province import router as province_router
from app.routers.city import router as city_router
from app.routers.village import router as village_router
from app.routers.factory import router as factory_router
from app.routers.measure_unit import router as measure_unit_router
from app.routers.pesticide import router as pesticide_router
from fastapi.middleware.cors import CORSMiddleware
from app.routers import auth
app = FastAPI(title="Havirkesht API")


@app.get("/")
def read_root():
    return {"message": "FastAPI is working!"}


app.include_router(users_router)
app.include_router(province_router)
app.include_router(city_router)
app.include_router(village_router)
app.include_router(factory_router)
app.include_router(measure_unit_router)
app.include_router(pesticide_router)
app.include_router(auth.router, tags=["Auth"])
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)