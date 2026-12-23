FROM europe-north1-docker.pkg.dev/cgr-nav/pull-through/nav.no/jre:openjdk-25-headless
WORKDIR /app
COPY build/libs/app.jar app.jar
ENV JDK_JAVA_OPTIONS="-XX:+UseCompactObjectHeaders -XX:MaxRAMPercentage=75 -Dlogback.configurationFile=logback.xml"
ENV TZ="Europe/Oslo"

COPY data /app/data
COPY templates /app/templates
COPY fonts /app/fonts
COPY resources /app/resources

EXPOSE 8080
USER nonroot
ENTRYPOINT ["java", "-jar", "app.jar"]
