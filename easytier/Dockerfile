# Thin Home Assistant wrapper around the official EasyTier image (multi-arch manifest).
ARG BUILD_FROM=ghcr.io/home-assistant/base:3.20
ARG BUILD_VERSION=2.7.2

FROM easytier/easytier:v2.7.2 AS easytier-upstream

FROM ${BUILD_FROM}

ARG BUILD_ARCH
ARG BUILD_DATE
ARG BUILD_DESCRIPTION
ARG BUILD_NAME
ARG BUILD_REF
ARG BUILD_REPOSITORY
ARG BUILD_VERSION

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN apk add --no-cache tini jq

COPY --from=easytier-upstream /usr/local/bin/easytier-core /usr/local/bin/easytier-core
COPY --from=easytier-upstream /usr/local/bin/easytier-cli /usr/local/bin/easytier-cli

COPY rootfs /

LABEL \
    io.hass.name="${BUILD_NAME}" \
    io.hass.description="${BUILD_DESCRIPTION}" \
    io.hass.arch="${BUILD_ARCH}" \
    io.hass.type="addon" \
    io.hass.version="${BUILD_VERSION}" \
    maintainer="Herbert Gao" \
    org.opencontainers.image.title="${BUILD_NAME}" \
    org.opencontainers.image.description="${BUILD_DESCRIPTION}" \
    org.opencontainers.image.source="https://github.com/${BUILD_REPOSITORY}" \
    org.opencontainers.image.version="${BUILD_VERSION}"