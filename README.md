# System Bootstrap & Installer Scripts

This repository contains a small collection of Linux system bootstrap and installer scripts used to configure servers, add users, and install common developer tooling.

## Purpose
- Centralized scripts for common system setup tasks on Linux hosts.

## Scripts
- [1_Server_Config.sh](1_Server_Config.sh) — server configuration tasks.
- [2_New_User.sh](2_New_User.sh) — add and configure a new user.
- [check_dev_tools.sh](check_dev_tools.sh) — verify developer tools are present.
- [check_ssh_permissions.sh](check_ssh_permissions.sh) — validate SSH file permissions.
- [install_dev_tools.sh](install_dev_tools.sh) — install common development packages.
- [install_docker.sh](install_docker.sh) — install Docker engine and dependencies.
- [install_npm_and_yarn.sh](install_npm_and_yarn.sh) — install Node.js package managers.
- [install_uv.sh](install_uv.sh) — installs `uv` via remote installer: `curl -LsSf https://astral.sh/uv/install.sh | sh`

## Usage

- Inspect scripts before running them.

  ```bash
  less README.md
  less install_uv.sh
  ```

- Make a script executable and run it:

  ```bash
  chmod +x install_uv.sh
  ./install_uv.sh
  # or
  bash install_uv.sh
  ```

## Contributing

- Open issues or submit a pull request with improvements, bug fixes, or new scripts.

## License

- None specified. Add a `LICENSE` file if you want to declare a license.
