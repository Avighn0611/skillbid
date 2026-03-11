from pydantic import BaseModel, EmailStr
from typing import Literal


class SignupRequest(BaseModel):
    name: str
    phone: str
    email: EmailStr
    password: str
    location: str
    role: Literal["client", "worker"]


class LoginRequest(BaseModel):
    email: EmailStr
    password: str


class AuthResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"
    role: str       # 'client' | 'worker'
    name: str
    user_id: int
