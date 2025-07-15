# runtime-only image
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY *.jar app.jar          # 或 COPY *.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]
