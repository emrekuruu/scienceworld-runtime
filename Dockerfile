FROM eclipse-temurin:11-jre-jammy@sha256:22a7a164657075683c69d83e55183586b1f0e72106cb11bbb96c77e32d4c92f4 AS java
FROM python:3.11-slim@sha256:07d4824036af339fa1b6ef769cc99d9c10a141769538b52b3b597c84f7a7b535
ENV JAVA_HOME=/opt/java/openjdk PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 JAVA_TOOL_OPTIONS=-XX:ActiveProcessorCount=2
ENV PATH=/opt/java/openjdk/bin:$PATH
COPY --from=java /opt/java/openjdk /opt/java/openjdk
RUN pip install --no-cache-dir 'scienceworld==1.2.3' 'py4j==0.10.9.9' && java -version
WORKDIR /app
LABEL org.opencontainers.image.source="https://github.com/emrekuruu/scienceworld-runtime"
