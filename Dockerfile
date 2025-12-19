# On définit un argument avec une valeur par défaut
ARG PYTHON_VER=3.12
FROM python:${PYTHON_VER}-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .

CMD ["pytest", "test_calcul.py"]