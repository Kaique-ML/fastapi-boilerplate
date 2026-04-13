"""Rotas de autenticação: register, login, refresh, logout."""
from fastapi import APIRouter, HTTPException, status
from pydantic import BaseModel, EmailStr
from app.core.security import hash_password, verify_password, create_access_token

router = APIRouter()

class RegisterRequest(BaseModel):
    email: EmailStr
    password: str
    name: str

class LoginRequest(BaseModel):
    email: EmailStr
    password: str

class TokenResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"

@router.post("/register", status_code=status.HTTP_201_CREATED)
async def register(data: RegisterRequest):
    hashed = hash_password(data.password)
    # TODO: salvar no banco
    return {"message": "Usuário criado com sucesso", "email": data.email}

@router.post("/login", response_model=TokenResponse)
async def login(data: LoginRequest):
    # TODO: buscar no banco e verificar senha
    token = create_access_token(subject=data.email)
    return TokenResponse(access_token=token)
