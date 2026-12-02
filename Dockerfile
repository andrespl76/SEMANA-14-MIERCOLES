FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Copiamos requirements e instalamos DIRECTAMENTE aquí (como root)
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Creamos el usuario no-root
RUN addgroup --system django && \
    adduser --system --ingroup django django

# Copiamos el código
COPY . .

# Damos permisos al usuario
RUN chown -R django:django /app

# Cambiamos al usuario no-root
USER django

EXPOSE 8000

# Healthcheck
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8000/health/')" || exit 1

# Ejecutamos Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "product_service.wsgi:application"]