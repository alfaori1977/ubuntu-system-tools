#!/bin/bash

# Script to check installation status of development and system tools
# Usage: bash check_dev_tools.sh

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Symbols
CHECK="✓"
CROSS="✗"
INFO="ℹ"

# Counters
total=0
installed=0
missing=0

# Function to check if a command exists
check_tool() {
    local tool=$1
    local package=$2
    local alias=${3:-$tool}
    total=$((total + 1))
    
    if command -v "$tool" &> /dev/null; then
        if [ "$tool" != "$alias" ]; then
            echo -e "${GREEN}${CHECK}${NC} ${tool} ($alias)"
        else
            echo -e "${GREEN}${CHECK}${NC} ${alias}"
        fi
        installed=$((installed + 1))
        return 0
    else
        echo -e "${RED}${CROSS}${NC} ${alias} ${YELLOW}(install: ${package})${NC}"
        missing=$((missing + 1))
        return 1
    fi
}

# Function to check if a package is installed
check_package() {
    local package=$1
    total=$((total + 1))
    
    if dpkg -l 2>/dev/null | grep -qE "^ii\s+$package(:|\ )"; then
        echo -e "${GREEN}${CHECK}${NC} ${package}"
        installed=$((installed + 1))
        return 0
    else
        echo -e "${RED}${CROSS}${NC} ${package}"
        missing=$((missing + 1))
        return 1
    fi
}

clear
echo -e "${BOLD}${BLUE}=========================================="
echo -e "  Development Tools Installation Check"
echo -e "==========================================${NC}"
echo ""

# BUILD TOOLS
echo -e "${BOLD}${BLUE}📦 BUILD TOOLS & COMPILERS${NC}"
echo "─────────────────────────────────────────"
check_tool "gcc" "build-essential"
check_tool "g++" "build-essential"
check_tool "make" "build-essential"
check_tool "cmake" "cmake"
check_tool "autoconf" "autoconf"
check_tool "automake" "automake"
check_package "libtool" "libtool"
check_tool "pkg-config" "pkg-config"
echo ""

# DEVELOPMENT LIBRARIES
echo -e "${BOLD}${BLUE}📚 DEVELOPMENT LIBRARIES${NC}"
echo "─────────────────────────────────────────"
check_package "python3-dev"
check_package "python3-pip"
check_package "libssl-dev"
check_package "libffi-dev"
check_package "libxml2-dev"
check_package "zlib1g-dev"
check_package "gnome-keyring"
check_package "libsecret-1-0"
echo ""

# VERSION CONTROL & DOWNLOAD TOOLS
echo -e "${BOLD}${BLUE}🔄 VERSION CONTROL & DOWNLOAD${NC}"
echo "─────────────────────────────────────────"
check_tool "git" "git"
check_tool "gh" "gh"
check_tool "curl" "curl"
check_tool "wget" "wget"
check_tool "rsync" "rsync"
echo ""

# NETWORK TOOLS
echo -e "${BOLD}${BLUE}🌐 NETWORK DIAGNOSTIC TOOLS${NC}"
echo "─────────────────────────────────────────"
check_tool "ping" "iputils-ping"
check_tool "traceroute" "traceroute"
check_tool "mtr" "mtr"
check_tool "netstat" "net-tools"
check_tool "ss" "iproute2"
check_tool "ip" "iproute2"
check_tool "ifconfig" "net-tools"
check_tool "tcpdump" "tcpdump"
check_tool "nmap" "nmap"
check_tool "nc" "netcat"
check_tool "telnet" "telnet"
check_tool "dig" "dnsutils"
check_tool "nslookup" "dnsutils"
check_tool "whois" "whois"
check_tool "iftop" "iftop"
check_tool "nethogs" "nethogs"
check_tool "nload" "nload"
echo ""

# SYSTEM DIAGNOSTIC TOOLS
echo -e "${BOLD}${BLUE}🔧 SYSTEM DIAGNOSTIC TOOLS${NC}"
echo "─────────────────────────────────────────"
check_tool "strace" "strace"
check_tool "ltrace" "ltrace"
check_tool "lsof" "lsof"
check_tool "htop" "htop"
check_tool "iotop" "iotop"
check_tool "iostat" "sysstat"
check_tool "vmstat" "sysstat"
check_tool "mpstat" "sysstat"
echo ""

# UTILITIES
echo -e "${BOLD}${BLUE}🛠️  UTILITIES${NC}"
echo "─────────────────────────────────────────"
check_tool "vim" "vim"
check_tool "nano" "nano"
check_tool "tree" "tree"
check_tool "jq" "jq"
check_tool "unzip" "unzip"
check_tool "zip" "zip"
check_tool "tar" "tar"
check_tool "screen" "screen"
check_tool "tmux" "tmux"
check_tool "ncdu" "ncdu"
check_tool "bc" "bc"
check_tool "wg" "wireguard" "wireguard"
echo ""

# DEVELOPMENT 
echo -e "${BOLD}${BLUE}💻 DEVELOPMENT ENVIRONMENTS${NC}"
echo "─────────────────────────────────────────"
check_tool "node" "nodejs"
check_tool "npm" "npm"
check_tool "yarn" "yarn"
check_tool "docker" "docker-ce"
check_tool "docker-compose" "docker-compose"
echo ""

# SUMMARY
echo -e "${BOLD}${BLUE}=========================================="
echo -e "  SUMMARY"
echo -e "==========================================${NC}"
echo ""

percentage=$((installed * 100 / total))

echo -e "Total tools checked: ${BOLD}${total}${NC}"
echo -e "${GREEN}Installed: ${BOLD}${installed}${NC} ${GREEN}(${percentage}%)${NC}"
echo -e "${RED}Missing: ${BOLD}${missing}${NC}"
echo ""

if [ $missing -eq 0 ]; then
    echo -e "${GREEN}${BOLD}🎉 All tools are installed!${NC}"
elif [ $missing -lt 10 ]; then
    echo -e "${YELLOW}${INFO} Almost there! Just a few tools missing.${NC}"
    echo -e "${YELLOW}Run the installation script to complete setup.${NC}"
else
    echo -e "${RED}${INFO} Many tools are missing.${NC}"
    echo -e "${YELLOW}Run: ${BOLD}sudo bash install_dev_tools.sh${NC}"
fi

echo ""
echo -e "${BLUE}─────────────────────────────────────────${NC}"
echo ""