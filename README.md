# 上岸通 · 后端服务

Spring Boot 3.2.5 + JDK 17。账号、题库试卷、答题记录、笔记、题型方法卡、每日清单、课程、时政，并自带题库静态文件（`/files/**`），不依赖 nginx。

## 目录
- `app.jar` —— 后端程序（已内置 PostgreSQL 驱动）
- `files/papers` —— 12 套广西行测真题 JSON
- `files/bytype` —— 29 类题型分桶 JSON
- `files/img` —— 题目材料图片
- `Dockerfile` —— 容器构建文件（读 `PORT`，默认 8080）

## 两种数据源

**A. 内嵌 H2（本地/有持久盘的机器）**：什么都不用设，数据落在 `/app/data`。

**B. PostgreSQL（Render / Fly 这类没有持久磁盘的免费容器，配合 Neon）**：

| 环境变量 | 值 |
| --- | --- |
| `SPRING_DATASOURCE_URL` | `jdbc:postgresql://<host>/neondb?sslmode=require` |
| `SPRING_DATASOURCE_DRIVER_CLASS_NAME` | `org.postgresql.Driver` |
| `SPRING_DATASOURCE_USERNAME` | `<user>` |
| `SPRING_DATASOURCE_PASSWORD` | `<password>` |
| `SPRING_SQL_INIT_SCHEMA_LOCATIONS` | `classpath:schema-pg.sql` |
| `SAT_FILES` | `/app/files` |
| `SAT_ADMIN_KEY` | 自定义管理口令 |

题库是静态文件，直接打进镜像，所以不需要持久盘。

## 自检
- `GET /api/health` → `{"ok":true,"today":N}`
- `GET /files/bytype/index.json` → 200，约 17KB

## 构建
```bash
docker build -t shangantong-server .
docker run -d -p 8080:8080 --env-file .env shangantong-server
```

App 里「我的 → 服务器 → 修改」填部署得到的域名即可（**不带 `/sat`**）。
