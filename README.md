# Fedora Workstation Setup

A lightweight Bash automation for configuring a Fedora Workstation development environment.

This project is part of **KNICT - Open Source Thoughts**, where we explore Linux, open-source technologies, and practical automation,

## Overview
the setup.sh automates the essential workstation configuration tasks that we previously performed manually

It is designed for **Fedora Workstation 45 on ARM64 (aarch64)**, running on Oracle VirtualBox on Apple Silicon. Other Fedora environments have not been tested

The script performs the following operations
* Validates that the operation system is Fedora
* Verifies that DNF ans Flatpak are available
* Requests administrative authorization using sudo
* Updates Fedora RPM packages
* Ensures Git, Python, pip and Libre office are installed
* Configures the system-wide Flathub repository is necessary
* Ensures Visual Studio code is installed through Flatpak

The script can he executed repeatedly without intentionally reinstalling applications that are already available.

## Requirements

* Fedora Linux with Bash
* DNF and Flatpak
* Internet connectivity
* A user account to execute commands with sudo

## Installation

Clone the repository
'''bash
git clone https://github.com/roelknippen/fedora-workstation-setup.git
'''

Navigation to the project directory
'''bash
cd fedora-workstation-setup
'''

Make the script executable:
'''bash
chmod +x setup.sh
'''

Execute the workstation setup
''' bash
./setup.sh
'''

## Document Structure

''' text
+ Fedora-workstation-setup/
    + README.md
    + setup.sh
'''

## Related Articles

This project accompanies our Fedora Workstation series on [**KNICT - Open Source Thoughts**] (https://blog.knict.nl)

read the first article:
[Building a Fedora Workstation on Apple Silicon with VirtualBox] (https://blog.knict.nl/articles/building-a-fedora-workstation-on-apple-silicon-with-virtualbox)

explore more articles at [blog.knict.nl] (https://blog.knict.nl)

## Disclaimer

this project is provided as a practical learning example. Review and test the script before using it on your own systems 

For production environments, additional security, compatibility, and change management may be required