FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# Install additional packages
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
    build-essential=12.10ubuntu1 \
    pkg-config=1.8.1-2build1 \
    libssl-dev=3.0.13-0ubuntu3.9 \
    libclang-dev=1:18.0-59~exp2 \
    curl=8.5.0-2ubuntu10.8 \
    git=1:2.43.0-1ubuntu7.3 \
    jq=1.7.1-3ubuntu0.24.04.2 \
    zsh=5.9-6ubuntu2 \
    && apt-get clean -y && rm -rf /var/lib/apt/lists/*

# Set zsh as default shell
RUN usermod -s /usr/bin/zsh vscode

# Switch to vscode user
USER vscode

# Set working directory
WORKDIR /workspaces/workspace