FROM docker.io/library/node:20-slim

# Install system dependencies if needed (e.g., git is often required for agent tools)
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install OpenCode CLI globally
RUN npm install -g opencode-ai

# Set a default working directory for raw container usage
# This acts as a safe fallback if the container is run without directory mounts
WORKDIR /workspace

# Entrypoint to the CLI
ENTRYPOINT ["opencode"]
