FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ARG NODE_VERSION=22.23.2

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        nginx \
        xz-utils \
    && curl --fail --silent --show-error --location \
        "https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-x64.tar.xz" \
        --output /tmp/node.tar.xz \
    && tar -xJf /tmp/node.tar.xz --strip-components=1 --directory /usr/local \
    && npm install --global npm@10.9.8 \
    && rm -f /tmp/node.tar.xz \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

EXPOSE 8080

