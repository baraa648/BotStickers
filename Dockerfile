FROM node:20-bookworm-slim

# تثبيت ffmpeg والأدوات الأساسية لمعالجة الفيديو والصوت
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# نسخ ملفات الاعتماد وتثبيت المكتبات
COPY package*.json ./
RUN npm install --omit=dev --no-audit --no-fund

# نسخ باقي ملفات البوت
COPY . .

# تشغيل البوت
CMD ["node", "index.js"]
