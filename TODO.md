# Home Assistant Setup TODO List

This list tracks the steps needed to transition from GitHub Codespaces to a local Docker environment on your machine for full device discovery (Gree, Comfee).

## 🚀 Immediate Steps (When switching to Local Docker)
- [ ] **Clone/Pull Repository**: Ensure this repository is cloned onto your local machine.
- [ ] **Start Home Assistant**: Run `docker-compose up -d` in the project root.
- [ ] **Onboarding**: Access `http://localhost:8123` and create your owner account.
- [ ] **Install HACS**:
    - [ ] Run `./scripts/setup-hacs.sh`.
    - [ ] Restart Home Assistant (Settings -> System -> Restart).

## 🔌 Device Integration
- [ ] **Tuya Integration**:
    - [ ] Add Tuya integration in HA.
    - [ ] Login with Tuya/Smart Life app credentials.
- [ ] **Gree Integration**:
    - [ ] Verify auto-discovery of Gree HVAC units.
    - [ ] Add the integration and name your devices.
- [ ] **Comfee (Midea) Integration**:
    - [ ] Open HACS menu.
    - [ ] Search for and install "Midea AC LAN".
    - [ ] Restart Home Assistant.
    - [ ] Add "Midea AC LAN" via Settings -> Integrations.

## 🛠️ Configuration & Dashboards
- [ ] **Organize Dashboard**: Group AC units by room.
- [ ] **Check YAML**: Verify that `configuration.yaml` in the `config/` folder is updating correctly as you make changes in the UI.
- [ ] **Secrets Management**: Move any sensitive tokens or IDs to `config/secrets.yaml` (ensure it remains ignored by git).

## 📦 Next Phase: Raspberry Pi 4
- [ ] Flash Home Assistant OS to MicroSD card.
- [ ] Transfer `config/` directory from local Docker to the Pi.
