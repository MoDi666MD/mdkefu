# MD云客服 —— Render 免费实例镜像（数据存 Turso 云数据库）
FROM node:22-bookworm

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl unzip \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# 拉取应用源码包（已含 Turso 适配层）
RUN curl -fsSL -o /tmp/src.zip https://aka.doubaocdn.com/s/aHw8EXniBS \
 && unzip -q /tmp/src.zip -d /app \
 && rm -f /tmp/src.zip

# 安装生产依赖
RUN npm ci --omit=dev --no-audit --no-fund

ENV NODE_ENV=production \
    PORT=3000 \
    MD_DATA_DIR=/app/data

EXPOSE 3000
CMD ["node", "server/index.js"]
