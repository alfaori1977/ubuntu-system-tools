#!/bin/bash

# Script to install essential development and system tools on Ubuntu
# Usage: sudo bash install_dev_tools.sh

set -e  # Exit on error

echo "=========================================="
echo "Installing Development and System Tools"
echo "=========================================="
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "Please run as root or with sudo"
    exit 1
fi

# Update package list
echo "[1/6] Updating package list..."
apt update

# Build essentials and compilers
echo ""
echo "[2/6] Installing build tools and compilers..."
apt install -y \
    build-essential \
    gcc \
    g++ \
    make \
    cmake \
    autoconf \
    automake \
    libtool \
    pkg-config

# Development libraries
echo ""
echo "[3/6] Installing development libraries..."
apt install -y \
    python3-dev \
    python3-pip \
    libssl-dev \
    libffi-dev \
    libxml2-dev \
    libxslt1-dev \
    zlib1g-dev \
    libbz2-dev \
    libreadline-dev \
    libsqlite3-dev \
    libncurses5-dev \
    libgdbm-dev \
    libnss3-dev \
    liblzma-dev \
    gnome-keyring \
    libsecret-1-0

# Version control and download tools
echo ""
echo "[4/6] Installing version control and download tools..."
apt install -y \
    git \
    gh \
    curl \
    wget \
    rsync \
    ca-certificates \
    gnupg \
    lsb-release 

# Network and system diagnostic tools
echo ""
echo "[5/6] Installing network and system diagnostic tools..."
apt install -y \
    net-tools \
    iproute2 \
    iputils-ping \
    dnsutils \
    traceroute \
    tcpdump \
    nmap \
    netcat-openbsd \
    telnet \
    whois \
    htop \
    iotop \
    strace \
    ltrace \
    lsof \
    sysstat \
    iftop \
    nethogs \
    nload \
    bmon

# Additional useful tools
echo ""
echo "[6/6] Installing additional useful tools..."
apt install -y \
    vim \
    nano \
    tree \
    jq \
    unzip \
    zip \
    tar \
    gzip \
    bzip2 \
    xz-utils \
    screen \
    tmux \
    mtr \
    ncdu \
    tree \
    bc \
    time \
    parallel \
    wireguard


# Install Node.js, npm, and yarn
./install_npm_and_yarn.sh

# Install Docker and Docker Compose
./install_docker.sh

echo ""
echo "=========================================="
echo "Installation complete!"
echo "=========================================="
echo ""
echo "Installed tools include:"
echo ""
echo "BUILD TOOLS:"
echo "  - gcc, g++, make, cmake"
echo "  - autoconf, automake, libtool"
echo ""
echo "DOWNLOAD TOOLS:"
echo "  - curl, wget, rsync"
echo ""
echo "VERSION CONTROL:"
echo "  - git"
echo ""
echo "NETWORK DIAGNOSTICS:"
echo "  - ping, traceroute, mtr"
echo "  - netstat, ss, ip, ifconfig"
echo "  - tcpdump, nmap, nc (netcat)"
echo "  - dnsutils (dig, nslookup)"
echo "  - whois, telnet"
echo ""
echo "SYSTEM DIAGNOSTICS:"
echo "  - strace, ltrace, lsof"
echo "  - htop, iotop, sysstat"
echo "  - iftop, nethogs, nload, bmon"
echo ""
echo "UTILITIES:"
echo "  - vim, nano, tree, jq"
echo "  - screen, tmux, ncdu"
echo "  - compression tools (zip, tar, gzip, etc.)"
echo ""
echo "DEVELOPMENT ENVIRONMENTS:"
echo "  - Node.js, npm, yarn"
echo "  - Docker, Docker Compose"
echo ""
echo "All tools are ready to use!"
echo ""