FROM harbor.wayne.com/apps/java-base:21-202607-otel.1

WORKDIR /app
COPY --chown=app:app target/app.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
