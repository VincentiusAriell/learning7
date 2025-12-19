# Root-level Dockerfile that copies the `e-learning` subfolder into the image
FROM python:3.11-slim

WORKDIR /app

# Install system build deps commonly required by packages like cryptography
RUN apt-get update && apt-get install -y \
    build-essential \
    gcc \
    libssl-dev \
    libffi-dev \
    python3-dev \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements and install
COPY e-learning/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Install Gunicorn explicitly
RUN pip install --no-cache-dir gunicorn

# Copy application code
COPY e-learning/ ./

# Ensure upload folder exists
RUN mkdir -p static/uploads

ENV FLASK_APP=app.py
ENV PYTHONUNBUFFERED=1

EXPOSE ${PORT:-5000}

# Use shell form so ${PORT} expands at runtime
CMD gunicorn --bind 0.0.0.0:${PORT:-5000} --workers 4 --timeout 120 app:app
