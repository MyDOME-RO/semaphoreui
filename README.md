# semaphoreui

Semaphore UI image extended with Python libraries needed by Ansible modules that
run on the Semaphore controller (e.g. `community.proxmox.*` needs `proxmoxer`).

Image: `ghcr.io/mydome-ro/semaphoreui:<semaphore-version>` (also `:latest`).

- Base version: `ARG SEMAPHORE_VERSION` in `Dockerfile`.
- Extra libraries: `requirements.txt` (installed into Semaphore's Ansible venv).
- CI (`.github/workflows/build.yml`): builds and smoke-tests on every PR/push;
  publishes `linux/amd64` + `linux/arm64` to GHCR on `main`, weekly, or manually.

New Version