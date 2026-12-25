
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*

COPY ["VOID-BANK-FINAL (1).zip", "/tmp/voidbank.zip"]

RUN unzip -q /tmp/voidbank.zip -d /app \
    && test -f /app/Void-Bank/requirements.txt \
    && test -f /app/Void-Bank/voidbank/__main__.py \
    && rm /tmp/voidbank.zip

WORKDIR /app/Void-Bank

RUN pip install --no-cache-dir -r requirements.txt

ENV PORT=3000

CMD ["sh", "-c", "python -m voidbank run"]
