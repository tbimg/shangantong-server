# 上岸通 · 服务器（ClawCloud Run 部署用）

一个 Spring Boot 3 后端 + 内嵌 H2 数据库，自带题库静态文件（`/files/**`），不依赖 nginx。

## 目录
- `app.jar` —— 后端程序
- `files/papers` —— 12 套广西行测真题 JSON
- `files/bytype` —— 29 类题型分桶 JSON
- `files/img` —— 题目材料图片
- `Dockerfile` —— 容器构建文件（端口 8080，数据目录 `/app/data`）

## 部署要点（ClawCloud Run）
1. 新建 App → 选 GitHub 仓库 → 自动识别 Dockerfile 构建
2. 区域选 **新加坡 / 日本**，规格 0.5 vCPU / 1 GB 内存
3. 端口填 **8080**
4. 存储：挂一个卷到 **`/app/data`**（H2 数据库落这里，不挂的话重建容器记录会丢）
5. 环境变量（可选）：`JAVA_TOOL_OPTIONS=-Xmx384m`，内存紧张时再往下调

部署完会得到一个 https 域名，形如 `https://xxxx.ap-northeast-1.clawcloudrun.com`。
App 里「我的 → 服务器 → 修改」填这个域名即可（**不带 `/sat`**）。

## 自检
- `GET /api/health` → `{"ok":true,"today":N}`
- `GET /files/bytype/index.json` → 200，约 17KB

## 本地跑（有 Docker 的机器）
```bash
docker build -t shangantong .
docker run -p 8080:8080 -v $(pwd)/data:/app/data shangantong
```

## 备注
- 时政抓取每天 06:30 跑一次（容器时区默认 UTC，需要北京时间可在环境变量加 `TZ=Asia/Shanghai`）
- 管理员 key 在 `application.yml` 里，公网暴露的话建议换掉
