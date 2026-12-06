# MD云客服 · Render 免费部署（Turso 云数据库持久化）

访客打开网址即可直接对话，无需注册登录。

- 应用：Node.js + Express + WebSocket 单容器
- 数据：Turso 云数据库（SQLite 兼容，免费 5GB，无需信用卡），重启/重新部署不丢数据
- 部署：`render.yaml` 一键蓝图（免费实例、新加坡区域）

## 部署

1. 先在 Turso 创建一个数据库，拿到 `libsql://...` 地址和访问 Token
2. 打开 https://render.com/deploy?repo=https://github.com/MoDi666MD/mdkefu
3. 填入 `TURSO_DATABASE_URL`、`TURSO_AUTH_TOKEN` 两个环境变量
4. 点 Deploy，3-5 分钟后拿到 `https://xxx.onrender.com`

## 免费层限制

| 限制 | 影响 |
| --- | --- |
| 15 分钟无请求休眠 | 休眠后首次访问 30-60 秒冷启动 |
| 512MB 内存 / 0.1 CPU | 适合演示与轻量使用 |
| Turso 空闲 10 天归档 | 需在控制台或 CLI 取消归档 |
| 上传的图片存本地临时盘 | 重启后旧图片链接失效（文字消息不受影响） |

## 默认账号

- 管理员：`admin` / `admin123`
- 客服：`xiaomei` / `kefu123456`、`xiaogang` / `kefu123456`

> 上线后请第一时间修改默认密码。
