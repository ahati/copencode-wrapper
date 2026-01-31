# OpenCode CLI Container Wrapper

## Intent
The goal of this project is to provide a **standalone, containerized version of the OpenCode CLI** that feels transparent to the user.
It allows you to run OpenCode without polluting your host system's global npm packages, while maintaining access to your projects and persistent data.

## Design
The solution uses a "transparent wrapper" strategy with focused isolation and optimization:

1.  **Multi-Engine Support**: Automatically detects and uses **Podman**, **Docker (rootless)**, or **Docker**.
    - It prioritizes Podman (uses `--userns=keep-id`) then falls back to Docker (uses `--user`).
2.  **Optimized Environment**: Uses `debian:bookworm-slim` and installs the OpenCode binary directly. 
    - **Size Reduction**: ~470MB (down from 2GB).

2.  **Granular Helper Script (`opencode`)**:
    - **Workdir**: Mounts `$PWD` to `$PWD`.
    - **Persistence**: Maps Host XDG directories to specific container paths:
        - `XDG_DATA_HOME/opencode` -> `/data`
        - `XDG_CACHE_HOME/opencode` -> `/cache`
    - **Isolation**: Uses an internal `/home/opencode` directory for temporary files.
3.  **VSCode Integration**:
    - Multi-indicator detection: `TERM_PROGRAM=vscode` or any `VSCODE_*` environment variables.
    - Passes all `VSCODE_*` and `TERM_PROGRAM` environment variables to container.
    - Automatically mounts VSCode-related files and sockets from environment variables.
    - Detects and mounts VSCode binary for "Open in Editor" functionality.
    - Uses `--network host` on Linux for seamless extension communication.
4.  **Lifecycle Management**:
    - `install.sh`: Deploys the wrapper to `~/.local/share/opencode-cli`.
    - `update.sh`: Fetches the latest version, builds a version-tagged image (e.g., `opencode-cli:1.1.48`), and updates the `latest` tag.
    - `uninstall.sh`: Removes the installation and cleans up images.

## Walkthrough

### Installation
To install:

```bash
./install.sh
```

### Usage
Run `opencode` just like a local binary:

```bash
opencode --version
opencode
```

### VSCode Integration

The container wrapper automatically detects when you're running from a VSCode terminal and enables full integration:

**Automatic Detection:**
- `TERM_PROGRAM=vscode`
- Any `VSCODE_*` environment variables present

**Integration Features:**
- ✅ Passes all `VSCODE_*` and `TERM_PROGRAM` environment variables to container
- ✅ Automatically mounts VSCode-related files and sockets
- ✅ Enables host networking (`--network host`) for extension communication
- ✅ Detects and mounts VSCode binary for "Open in Editor" functionality
- ✅ Validates all paths exist and are readable before launching container

### Updating
To update OpenCode to the latest version:

```bash
opencode-update
```

### Uninstallation
```bash
./uninstall.sh
```

