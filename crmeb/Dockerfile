# =============================================================================
# CRMEB 后端 Dockerfile - 使用预构建的 JAR
# 先运行 Maven 构建: mvn package -DskipTests
# =============================================================================
FROM eclipse-temurin:17-jre

WORKDIR /app
COPY crmeb-admin/target/CrmebAdmin.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-Dfile.encoding=UTF-8", "-Dsun.jnu.encoding=UTF-8", "-jar", "app.jar"]