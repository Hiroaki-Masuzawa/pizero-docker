FROM nvidia/cuda:12.4.1-cudnn-devel-ubuntu22.04

# 必要なパッケージのインストールと Python のセットアップ
RUN apt update && \
    apt install -y --no-install-recommends \
        build-essential \
        cmake \
        git \
        pkg-config \
        python3 \
        python3-dev \
        python3-pip \
        python-is-python3 \
        libavformat-dev \
        libavcodec-dev \
        libavdevice-dev \
        libavutil-dev \
        libswscale-dev \
        libswresample-dev \
        libavfilter-dev \
        libxkbcommon-x11-0 \
        libx11-xcb1 \
        libgl1-mesa-glx \
        vulkan-tools \
        mesa-utils && \
    python3 -m pip install --upgrade pip && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

# lerobot をクローンしてインストール
WORKDIR /workspace
RUN git clone https://github.com/huggingface/lerobot.git

WORKDIR /workspace/lerobot
RUN pip install --no-cache-dir -e ".[pi0,pusht,aloha]"
