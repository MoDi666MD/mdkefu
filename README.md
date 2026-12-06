# MD云客服 · 一键部署仓库

本仓库只用于把「MD云客服」部署到免费平台 Render（无需信用卡）。

- 应用源码：构建时由 `Dockerfile` 拉取已发布源码包并安装依赖
- 服务形态：Node.js + Express + SQLite + WebSocket 单容器
- 部署配置：`render.yaml`（免费实例、新加坡区域）

## 一键部署

打开：https://render.com/deploy?repo=https://github.com/MoDi666MD/mdkefu

用邮箱或 GitHub 登录后点一次 **Deploy**，约 3-5 分钟即可拿到 `https://xxxx.onrender.com` 地址。

## 免费实例的已知限制

| 限制 | 影响 |
| --- | --- |
| 15 分钟无请求休眠 | 休眠后首次访问需 30-60 秒冷启动 |
| 磁盘非持久化 | 重启/重新部署后数据回到初始状态（默认账号、演示知识库） |
| 512MB 内存 / 0.1 CPU | 适合演示与轻量使用 |

需要长期保存数据，可后续升级付费磁盘（约 $7/月）或改用云数据库。

## 默认账号

- 管理员：`admin` / `admin123`
- 客服：`xiaomei` / `kefu123456`、`xiaogang` / `kefu123456`

> 上线后请第一时间修改默认密码。
