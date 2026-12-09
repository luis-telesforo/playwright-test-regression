ARG BASE_IMAGE=ghcr.io/actions/actions-runner:2.338.0

FROM alpine:3 AS driver
ARG PLAYWRIGHT_VERSION=1.65.2
ADD https://repo1.maven.org/maven2/com/microsoft/playwright/driver-bundle/${PLAYWRIGHT_VERSION}/driver-bundle-${PLAYWRIGHT_VERSION}.jar /driver.jar
RUN unzip -q /driver.jar driver/linux/node -d /out && chmod +x /out/driver/linux/node

FROM ${BASE_IMAGE}
COPY --from=driver /out/driver/linux/node /node
CMD ["/bin/sh", "-c", "ldd /node | grep 'not found'; /node --version"]