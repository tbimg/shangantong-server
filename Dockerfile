FROM eclipse-temurin:17-jre

WORKDIR /app

# 后端程序 + 题库静态文件（papers / bytype / img）
COPY app.jar /app/app.jar
COPY files /app/files

# 数据目录（H2 文件库），部署时把这个目录挂持久卷，重建容器才不会丢记录
RUN mkdir -p /app/data

ENV SAT_FILES=/app/files
ENV JAVA_TOOL_OPTIONS="-Xmx384m -XX:MaxMetaspaceSize=160m -Dfile.encoding=UTF-8"
EXPOSE 8080

CMD ["java", "-jar", "/app/app.jar", "--server.port=8080", "--spring.datasource.url=jdbc:h2:file:/app/data/shangantong;MODE=MySQL;AUTO_SERVER=TRUE"]
