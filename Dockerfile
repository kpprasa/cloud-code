FROM node:20-slim

LABEL org.opencontainers.image.source=https://github.com/kpprasa/cloud-code

ARG TZ
ENV TZ="$TZ"

ARG CLAUDE_CODE_VERSION=latest

USER root

RUN apt-get update && apt-get install -y --no-install-recommends \
    less \
    git \
    procps \
    sudo \
    fzf \
    zsh \
    unzip \
    gh \
    jq \
    vim \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /home/node /workspace && \
    chown -R node:node /home/node /workspace

RUN echo "node ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/node \
    && chmod 0440 /etc/sudoers.d/node

WORKDIR /workspace

USER node

ENV NPM_CONFIG_PREFIX=/home/node/.npm-global
ENV PATH=$PATH:/home/node/.npm-global/bin

ENV SHELL=/bin/zsh
ENV EDITOR=vim
ENV VISUAL=vim

RUN mkdir -p /home/node/.npm-global && \
    npm install -g @anthropic-ai/claude-code

CMD ["claude", "--dangerously-skip-permissions", "--remote-control"]