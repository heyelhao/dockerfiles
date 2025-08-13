# 文件名: Dockerfile
FROM --platform=linux/arm64 debian:12

ARG http_proxy
ARG https_proxy

# 设置构建时代理
ENV http_proxy=${http_proxy} \
    https_proxy=${https_proxy}

# 安装编译工具
RUN apt-get update && \
    apt-get install -y build-essential && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /autel
# 清除运行时环境变量（避免泄露）
ENV http_proxy= \
    https_proxy=