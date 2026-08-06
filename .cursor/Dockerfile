FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
      build-essential \
      g++-13 \
      libstdc++-13-dev \
      cmake \
      git \
      curl \
      golang-go \
      python3 \
      libasound2-dev \
      libpulse-dev \
      libudev-dev \
      libx11-dev \
      libxext-dev \
      libxrandr-dev \
      libxcursor-dev \
      libxi-dev \
      libxss-dev \
      libdrm-dev \
      libgbm-dev \
      libgl1-mesa-dev \
      libegl1-mesa-dev \
      libwayland-dev \
      libxkbcommon-dev \
      libdecor-0-dev \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash ubuntu 2>/dev/null || true

USER ubuntu
