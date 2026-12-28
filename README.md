# Fedora Workstation Setup

A lightweight Bash automation project for configuring a Fedora Workstation development environment.

This project is part of **KNICT — Open Source Thoughts**, where we explore Linux, open-source technologies, and practical automation.

## Overview

The `setup.sh` script automates essential workstation configuration tasks that we previously performed manually.

It is designed and tested for **Fedora Workstation 45 on ARM64 (aarch64)**, running in Oracle VirtualBox on Apple Silicon.

Other Fedora versions and processor architectures are not currently supported.

### Features

The script performs the following operations:

- Validates the Fedora version and ARM64 architecture.
- Verifies administrative privileges using `sudo`.
- Checks whether DNF and Flatpak are available.
- Refreshes Fedora repository metadata.
- Installs Git, Python 3, pip, and LibreOffice Writer.
- Configures the system-wide Flathub repository if necessary.
- Ensures Visual Studio Code is installed through Flatpak.
- Supports optional Fedora system updates.
- Stops when a critical command fails.

The script can be executed repeatedly without intentionally reinstalling applications that are already available.

## Requirements

- Fedora Workstation 45
- ARM64 (`aarch64`) architecture
- Bash
- DNF and Flatpak
- Internet connectivity
- A user account with `sudo` privileges

## Installation

Clone the public GitHub repository:

```bash
git clone https://github.com/RoelKnippen/fedora-workstation-setup.git
```

Navigate to the project directory:

```bash
cd fedora-workstation-setup
```

Make the script executable:

```bash
chmod +x setup.sh
```

Run the standard workstation setup:

```bash
./setup.sh
```

This installs the required development tools without performing a full Fedora system upgrade.

## Optional System Updates

The script also supports an optional system update:

```bash
./setup.sh --system-update
```

This runs a full Fedora RPM package update before installing the required development tools.

**Important:** The optional update process has not yet been fully validated. During testing, we encountered repository metadata errors and RPM checksum mismatches, including failures involving kernel packages.

The standard installation is currently the recommended, tested workflow.

## Repository Structure

```text
fedora-workstation-setup/
├── README.md
└── setup.sh
```

## Development Roadmap

We are continuing to improve the reliability of Fedora system updates.

Planned improvements include:

- Repository and package download validation.
- Improved error handling and diagnostics.
- Safer system update procedures.
- Post-update verification.
- More reliable kernel update handling.

These improvements will be developed and tested before being integrated into the standard workflow.

## Related Articles

This project accompanies our Fedora Workstation series on **KNICT — Open Source Thoughts**.

**Part 1:** [Building a Fedora Workstation on Apple Silicon with VirtualBox](https://blog.knict.nl/articles/building-a-fedora-workstation-on-apple-silicon-with-virtualbox/)

Explore more articles at [blog.knict.nl](https://blog.knict.nl).

## Disclaimer

This project is provided as a practical learning example. Review and test the scripts before using them on your own systems.

System updates may modify critical operating system components, including the Linux kernel. Create a backup or virtual machine snapshot before experimenting with updates.

For production environments, additional security, compatibility testing, and change management may be required.
