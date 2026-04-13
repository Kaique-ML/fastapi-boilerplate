"""Rotas de usuários: me, update, delete."""
from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel

router = APIRouter()

class UserResponse(BaseModel):
    id: str
    email: str
    name: str

@router.get("/me", response_model=UserResponse)
async def get_me():
    # TODO: pegar do token JWT
    return UserResponse(id="1", email="user@example.com", name="Usuário")

@router.put("/me")
async def update_me(name: str):
    return {"message": "Perfil atualizado", "name": name}
