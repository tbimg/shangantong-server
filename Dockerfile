FROM eclipse-temurin:17-jre

WORKDIR /app

# 后端程序 + 题库静态文件（papers / bytype / img）
COPY app.jar /app/app.jar
COPY files /app/files

# 本地 H2 目录占位；接 Postgres 时用环境变量覆盖数据源，这个目录不会被用到
RUN mkdir -p /app/data

ENV SAT_FILES=/app/files
# 免费容器内存只有 512MB，堆必须收小
ENV JAVA_TOOL_OPTIONS="-Xmx256m -XX:MaxMetaspaceSize=128m -Dfile.encoding=UTF-8"
ENV TZ=Asia/Shanghai
EXPOSE 8080

# Render / 多数平台用 PORT 指定端口
CMD ["sh","-c","java -jar /app/app.jar --server.port=${PORT:-8080}"]
