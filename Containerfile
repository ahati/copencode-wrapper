FROM docker.io/library/debian:bookworm-slim

# Install dependencies for downloading and running the binary
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    git \
    tar \
    libatomic1 \
    libgtk-3-0 \
    libx11-6 \
    && rm -rf /var/lib/apt/lists/*

# Install OpenCode CLI binary directly
RUN curl -fsSL https://opencode.ai/install | bash -s -- --no-modify-path && \
    mv /root/.opencode/bin/opencode /usr/local/bin/opencode && \
    rm -rf /root/.opencode && \
    mkdir -p /home/opencode && chmod 777 /home/opencode

# Set default working directory
WORKDIR /workspace

# Entrypoint
ENTRYPOINT ["opencode"]
