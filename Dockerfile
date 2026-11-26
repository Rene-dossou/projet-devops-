FROM python:3.12-slim
ARG VCS_REF
LABEL org.opencontainers.image.revision=$VCS_REF

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
USER root
RUN apt-get update && apt-get upgrade -y && apt-get clean && rm -rf /var/lib/apt/lists/*
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && pip install --no-cache-dir --upgrade "setuptools>=78.1.1"
COPY app.py .
USER 10001:10001
EXPOSE 5000
CMD ["python", "app.py"]
