#!/bin/bash
function install_npm() {
    # Install Node.js and npm
    sudo apt update
    curl -fsSL https://deb.nodesource.com/setup_22.x | sudo bash - 
    sudo apt install -y nodejs
    

    # Verify installation
    node -v    
    npm -v

    curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
    source ~/.bashrc
    nvm install 22
    nvm use 22

}
function install_yarn() {
    corepack enable
    corepack prepare yarn@stable --activate
    yarn -v
}

#install_npm
install_yarn
