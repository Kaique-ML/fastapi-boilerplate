# ---------------------------------------------------------
# Estágio 1: Builder (Instala dependências e constrói o ambiente)
# ---------------------------------------------------------
FROM python:3.11-slim as builder

# Define variáveis de ambiente para o Python não criar arquivos .pyc
# e não fazer buffer de saída (melhor para logs)
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Define o diretório de trabalho para a compilação
WORKDIR /build

# Instala dependências de sistema necessárias para compilar pacotes Python
# (como drivers do PostgreSQL se não forem pré-compilados)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Copia apenas os arquivos de requisitos primeiro para aproveitar o cache do Docker
COPY requirements.txt .
# Opcional: COPY requirements-dev.txt . (se for imagem de desenvolvimento)

# Cria o ambiente virtual e instala as dependências
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# ---------------------------------------------------------
# Estágio 2: Runner (Imagem final, leve e segura)
# ---------------------------------------------------------
FROM python:3.11-slim as runner

# Define variáveis de ambiente novamente na imagem final
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1
ENV PATH="/opt/venv/bin:$PATH"

# Instala apenas as dependências de runtime necessárias (como libpq para o Postgres)
RUN apt-get update && apt-get install -y --no-install-recommends \
    libpq5 \
    && rm -rf /var/lib/apt/lists/*

# Copia o ambiente virtual do estágio de builder
COPY --from=builder /opt/venv /opt/venv

# Define o diretório de trabalho na imagem final
WORKDIR /app

# Copia todo o código-fonte para dentro do contêiner
# (O .dockerignore deve filtrar o que não deve ir)
COPY . .

# Cria um usuário não-root para rodar a aplicação (boa prática de segurança)
RUN adduser --disabled-password --gecos "" appuser && \
    chown -R appuser:appuser /app
USER appuser

# Expoe a porta que o FastAPI vai rodar (padrão 8000)
EXPOSE 8000

# Comando padrão para rodar a aplicação em produção usando Gunicorn com Uvicorn workers
# Nota: O docker-compose.yml pode sobrescrever este comando para desenvolvimento com --reload
CMD ["gunicorn", "-k", "uvicorn.workers.UvicornWorker", "-b", "0.0.0.0:8000", "app.main:app"]