# GEMINI.md - BonisHome Project Context

## Project Overview
**BonisHome** is a smart home setup project, currently in its initial bootstrapping phase. The project environment is containerized using VS Code Dev Containers, providing a consistent development experience with pre-configured tools.

### Core Technologies
- **Node.js**: v24.15.0
- **Python**: v3.12.3
- **Home Assistant**: Testing via local Docker container.
- **Tooling**: `@google/gemini-cli`

## Building and Running
### Local Home Assistant Testing
To run a local instance of Home Assistant for testing (with support for local device discovery):
1. Ensure Docker and Docker Compose are installed on your **host machine**.
2. From the project root, run:
   ```bash
   docker-compose up -d
   ```
3. Access Home Assistant at `http://localhost:8123`.

### HACS Installation
Once the container is running, you can install HACS by running the following script from your host or via the devcontainer (if the volume is shared):
```bash
./scripts/setup-hacs.sh
```
Then restart the Home Assistant container.

## Development Conventions
### Fixed Versioning
- **Preference**: Always use fixed versions for Dev Container features and tools (e.g., `"version": "24.15.0"` instead of `"latest"`) to ensure environment stability and reproducibility.

### VS Code Extensions
The following extensions are recommended and configured in `.devcontainer/devcontainer.json`:
- **Home Assistant**: For `configuration.yaml` validation and snippets.
- **YAML**: General YAML support.
- **GitLens / Todo Tree**: For project management.

## Key Files
- `docker-compose.yml`: Defines the local HA testing environment.
- `config/`: Maps to the HA configuration directory (persistent).
- `scripts/setup-hacs.sh`: Script to install HACS.
- `.devcontainer/`: Dev container environment configuration.
