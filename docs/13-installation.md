# Installation Guide

Shellixa is currently optimized for Linux systems. Below are the various ways to get it running.

## 📦 Quick Install From Source

This repository currently ships as a Python and PyQt application under the `linux/` directory.

1. **Clone the repository**:
    ```bash
    git clone https://github.com/shellixa/shellixa.git
    cd shellixa
    ```

2. **Run the Linux installer script**:
    ```bash
    chmod +x linux/install.sh
    ./linux/install.sh
    ```

3. **Launch Shellixa**:
    ```bash
    ~/.local/bin/shellixa
    ```

The installer script will:
- create a local Python virtual environment in `linux/.venv`
- install dependencies from `linux/requirements.txt`
- create a launcher at `~/.local/bin/shellixa`
- create a desktop entry at `~/.local/share/applications/shellixa.desktop`

## 🧰 Manual Development Setup

If you prefer to install and run the project manually:

1. **Clone the repository**:
    ```bash
    git clone https://github.com/shellixa/shellixa.git
    cd shellixa/linux
    ```

2. **Create a virtual environment**:
    ```bash
    python3 -m venv .venv
    source .venv/bin/activate
    ```

3. **Install dependencies**:
    ```bash
    pip install --upgrade pip
    pip install -r requirements.txt
    ```

4. **Run the application**:
    ```bash
    python main.py
    ```

## 📦 Package Install (Planned)

Native Linux packages are part of the roadmap and can be added later as `.deb` and `.rpm` installers.

### Debian / Ubuntu (.deb)
```bash
wget https://github.com/shellixa/shellixa/releases/download/v1.0.0/shellixa_1.0.0_amd64.deb
sudo dpkg -i shellixa_1.0.0_amd64.deb
sudo apt install -f
```

### Fedora / RHEL (.rpm)
```bash
sudo dnf install https://github.com/shellixa/shellixa/releases/download/v1.0.0/shellixa-1.0.0.x86_64.rpm
```

These package commands are placeholders until packaging artifacts are published.

## 🚀 Post-Installation
After installing, you can find Shellixa in your application menu. On first launch, you will be prompted to set up your master password for the secure vault.

---

[← Contributing Guide](12-contributing.md) | [Index](README.md) | [License Information →](14-license.md)
