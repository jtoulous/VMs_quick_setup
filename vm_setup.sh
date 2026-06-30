#!/bin/bash

apt update
apt upgrade


##############     BASIC PACKAGES      ################
apt install -y \
    wget \
    curl \
    gpg \
    apt-transport-https \
    curl \
    git \
    vim \
    nano \
    htop \
    build-essential \
    make \
    unzip \
    zip \
    net-tools \
    openssh-server \
    ca-certificates \
    gnupg \
    lsb-release \
    software-properties-common \
    netcat-openbsd \
    dnsutils \
    iputils-ping \
    tree \
    jq \
    tmux \
    sudo \
    procps \
    man-db \
    less \
    bash-completion \
    ssh \
    rsync
#######################################################



##############     VSCODE INSTALL     ################
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg

install -D -o root -g root -m 644 packages.microsoft.gpg /etc/apt/keyrings/packages.microsoft.gpg
sh -c 'echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list'
rm -f packages.microsoft.gpg

apt update
apt install -y code
#######################################################



##############     DOCKER INSTALL     ################
apt install -y docker.io docker-compose
systemctl enable docker
systemctl start docker
#######################################################