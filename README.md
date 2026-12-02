# Product Service API - Semana 14

Aplicación Django REST Framework contenerizada con Docker y Docker Compose, conectada a PostgreSQL y desplegada con Gunicorn.

## 🏗️ Arquitectura
- **web**: Contenedor con Python 3.11-slim, Django 5.0, DRF y Gunicorn (ejecutado con usuario no-root).
- **db**: Contenedor con PostgreSQL 15.
- **Red**: Red interna (`app_network`) para comunicación entre servicios.
- **Volumen**: `postgres_data` para persistencia de la base de datos.

## 🛠️ Tecnologías
- Django 5.0 + Django REST Framework
- Docker + Docker Compose
- PostgreSQL 15
- Gunicorn
- Python 3.11

## 🚀 Instalación y Despliegue Local

1. Clona el repositorio.
2. Copia el archivo `.env.example` a `.env` y ajusta las credenciales:
   ```bash
   cp .env.example .env