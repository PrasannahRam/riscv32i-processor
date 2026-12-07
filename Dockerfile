FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    verilator \
    graphviz \
    xdot \
    gtkwave \
    make \
    git \
    build-essential \
    ca-certificates \
    curl \
    python3 \
    dbus-x11 \
    adwaita-icon-theme \
    && rm -rf /var/lib/apt/lists/*

# Install prebuilt OSS CAD Suite (includes modern Yosys with built-in slang plugin)
RUN ARCH=$(uname -m) && \
    if [ "$ARCH" = "x86_64" ]; then CAD_ARCH="linux-x64"; else CAD_ARCH="linux-arm64"; fi && \
    TAG=$(curl -s https://api.github.com/repos/YosysHQ/oss-cad-suite-build/releases/latest | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/') && \
    DATE_PART=$(echo "$TAG" | tr -d '-') && \
    curl -L "https://github.com/YosysHQ/oss-cad-suite-build/releases/download/${TAG}/oss-cad-suite-${CAD_ARCH}-${DATE_PART}.tgz" -o /tmp/oss-cad-suite.tgz && \
    tar -xzf /tmp/oss-cad-suite.tgz -C /opt && \
    rm /tmp/oss-cad-suite.tgz

# Put OSS CAD Suite tools (yosys with slang) on PATH
ENV PATH="/opt/oss-cad-suite/bin:${PATH}"

# Colored terminal text. Hostname is fixed to "rtl-lab" in the prompt, because the
# container hostname now follows the host (needed for X authentication).
RUN printf '%s\n' \
  'PS1="\[\033[1;35m\]\u@rtl-lab\[\033[0m\] \[\033[1;32m\]\w\[\033[0m\] \[\033[1;37m\]\$\[\033[0m\] "' \
  > /etc/sv-prompt.sh

WORKDIR /workspace