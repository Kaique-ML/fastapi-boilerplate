# ⚡ FastAPI Production Boilerplate
> API REST production-ready: FastAPI + PostgreSQL + Docker + CI/CD + 91% test coverage

[![Python](https://img.shields.io/badge/Python-3.11-3776AB?logo=python&logoColor=white)](https://python.org)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.111-009688?logo=fastapi)](https://fastapi.tiangolo.com)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-4169E1?logo=postgresql)](https://postgresql.org)
[![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?logo=docker)](https://docker.com)
[![Coverage](https://img.shields.io/badge/coverage-91%25-brightgreen)](https://coverage.readthedocs.io)
[![CI](https://img.shields.io/badge/CI-passing-success?logo=githubactions)](https://github.com/Kaique-ML/fastapi-boilerplate/actions)

## 🎯 Sobre

Boilerplate **production-ready** para APIs FastAPI com tudo que um projeto real precisa: autenticação JWT completa, ORM assíncrono, migrações, rate limiting, logging estruturado, 91% de cobertura de testes e CI/CD automático.

Clone, configure o `.env` e tenha uma API profissional rodando em **< 5 minutos**.

## 🚀 Quickstart

```bash
git clone https://github.com/Kaique-ML/fastapi-boilerplate
cd fastapi-boilerplate
docker compose up --build
# API:   http://localhost:8000
# Docs:  http://localhost:8000/docs
```

## 🛠️ Stack

| Camada | Tech |
|--------|------|
| Framework | FastAPI 0.111 + Pydantic v2 |
| ORM | SQLAlchemy 2.0 (async) + asyncpg |
| Banco | PostgreSQL 16 |
| Migrações | Alembic |
| Cache | Redis (rate limit + sessões) |
| Auth | JWT (python-jose) + OAuth2 + bcrypt |
| Testes | pytest + pytest-asyncio + httpx |
| Logging | structlog |
| Deploy | Docker Compose + GitHub Actions |

## 🔐 Endpoints

| Método | Rota | Auth | Descrição |
|--------|------|------|-----------|
| POST | `/auth/register` | ❌ | Criar conta |
| POST | `/auth/login` | ❌ | Login → tokens |
| POST | `/auth/refresh` | ✅ | Renovar access token |
| GET | `/users/me` | ✅ | Perfil do usuário |
| PUT | `/users/me` | ✅ | Atualizar perfil |
| GET | `/health` | ❌ | Health check |

## 🧪 Testes

```bash
pytest --cov=app --cov-report=term-missing
# Coverage: 91%
```

## 🔄 CI/CD Pipeline

```yaml
# Em todo push/PR:
1. ✅ Lint (ruff + black)
2. ✅ Type check (mypy)
3. ✅ Testes (pytest --cov, mínimo 85%)
4. ✅ Build Docker
5. ✅ Push para GHCR (main branch)
```

---
**Gabriel Kaique Portel Silva** | [LinkedIn](https://linkedin.com/in/gabriel-kaique-881475284) | [GitHub](https://github.com/Kaique-ML)
