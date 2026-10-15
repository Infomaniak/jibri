FROM maven:3.9-eclipse-temurin-21 AS vendor

WORKDIR /var/www/jibri

COPY . .

RUN mvn install -Dassembly.skipAssembly=false -DskipTests

FROM bitnamilegacy/kubectl:1.23.0 AS kubectl

FROM ghcr.io/jitsi/jibri:stable-11248

ARG CI_COMMIT_TAG
ENV SENTRY_RELEASE="${CI_COMMIT_TAG}"

COPY --from=kubectl /opt/bitnami/kubectl/bin/kubectl /usr/bin/kubectl
COPY --from=vendor /var/www/jibri/target/jibri-8.0-SNAPSHOT-jar-with-dependencies.jar /opt/jitsi/jibri/jibri.jar