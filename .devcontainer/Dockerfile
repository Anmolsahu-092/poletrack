FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# Keep FLUTTER_VERSION in step with the sdk constraint in pubspec.yaml.
ARG FLUTTER_VERSION=3.44.1

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl git unzip xz-utils \
    && curl -fsSL -o /tmp/google-chrome.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
    && apt-get install -y --no-install-recommends /tmp/google-chrome.deb \
    && rm /tmp/google-chrome.deb \
    && rm -rf /var/lib/apt/lists/* \
    && chown vscode:vscode /opt

ENV PATH=/opt/flutter/bin:$PATH

# Install Flutter as the codespace user so it can write to its own cache.
USER vscode

RUN curl -fsSL "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" \
    | tar -xJ -C /opt \
    && flutter config --no-analytics --enable-web \
    && flutter precache --web
