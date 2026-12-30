FROM python:3.13.3-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Start the game
CMD gunicorn --bind 0.0.0.0:${PORT:-8000} app:app
