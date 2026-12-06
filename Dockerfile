# MD云客服 —— 免费云平台（Render）部署镜像
# 说明：构建时拉取已发布的源码包，安装依赖后以 Node 运行。
FROM node:22-bookworm-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl unzip \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# 拉取源码包并解压（zip 内为单个中文目录，用 cp -a 通配取值）
RUN curl -fsSL -o /tmp/src.zip https://aka.doubaocdn.com/s/mkFNCsVlYi \
 && mkdir -p /tmp/src \
 && unzip -q /tmp/src.zip -d /tmp/src \
 && cp -a /tmp/src/*/. /app/ \
 && rm -rf /tmp/src /tmp/src.zip

# 安装生产依赖（better-sqlite3 自带预编译二进制，无需本地编译）
RUN npm ci --omit=dev || npm install --omit=dev

ENV NODE_ENV=production \
    PORT=3000 \
    MD_DATA_DIR=/app/data

EXPOSE 3000
CMD ["node", "server/index.js"]
