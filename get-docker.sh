#!/bin/sh

# get deb files
wget https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/containerd.io_1.7.21-1_amd64.deb
wget https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/docker-ce-cli_27.2.0-1~ubuntu.24.04~noble_amd64.deb
wget https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/docker-ce_27.2.0-1~ubuntu.24.04~noble_amd64.deb
wget https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/docker-compose-plugin_2.29.2-1~ubuntu.24.04~noble_amd64.deb
wget https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/docker-buildx-plugin_0.16.2-1~ubuntu.24.04~noble_amd64.deb

# make proxy conf file
sudo mkdir -p /etc/systemd/system/docker.service.d
cat >/tmp/http-proxy.conf <<EOF
[Service]
Environment="HTTP_PROXY=http://proxy.oit.umn.edu:3128/"
Environment="HTTPS_PROXY=http://proxy.oit.umn.edu:3128/"
EOF
sudo mv /tmp/http-proxy.conf /etc/systemd/system/docker.service.d/http-proxy.conf
sudo systemctl daemon-reload
sudo systemctl restart docker

sudo groupadd docker
sudo usermod -aG docker student


# install packages
sudo dpkg -i containerd.io_1.7.21-1_amd64.deb
sudo dpkg -i docker-ce-cli_27.2.0-1~ubuntu.24.04~noble_amd64.deb
sudo dpkg -i docker-ce_27.2.0-1~ubuntu.24.04~noble_amd64.deb
sudo dpkg -i docker-buildx-plugin_0.16.2-1~ubuntu.24.04~noble_amd64.deb
sudo dpkg -i docker-compose-plugin_2.29.2-1~ubuntu.24.04~noble_amd64.deb

