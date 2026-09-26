#!/bin/sh

# get deb files

wget https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/containerd.io_2.3.3-1~ubuntu.24.04~noble_amd64.deb
wget https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/docker-ce-cli_29.7.2-1~ubuntu.24.04~noble_amd64.deb
wget https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/docker-ce_29.7.2-1~ubuntu.24.04~noble_amd64.deb
wget https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/docker-compose-plugin_5.4.0-1~ubuntu.24.04~noble_amd64.deb
wget https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/docker-buildx-plugin_0.36.1-1~ubuntu.24.04~noble_amd64.deb

# make proxy conf file
sudo mkdir -p /etc/systemd/system/docker.service.d
cat >/tmp/http-proxy.conf <<EOF
[Service]
Environment="HTTP_PROXY=http://proxy.oit.umn.edu:3128/"
Environment="HTTPS_PROXY=http://proxy.oit.umn.edu:3128/"
EOF
sudo cp /tmp/http-proxy.conf /etc/systemd/system/docker.service.d/http-proxy.conf

sudo groupadd docker
sudo usermod -aG docker student


# install packages
sudo dpkg -i containerd.io_2.3.3-1~ubuntu.24.04~noble_amd64.deb
sudo dpkg -i docker-ce-cli_29.7.2-1~ubuntu.24.04~noble_amd64.deb
sudo dpkg -i docker-ce_29.7.2-1~ubuntu.24.04~noble_amd64.deb
sudo dpkg -i docker-compose-plugin_5.4.0-1~ubuntu.24.04~noble_amd64.deb
sudo dpkg -i docker-buildx-plugin_0.36.1-1~ubuntu.24.04~noble_amd64.deb

sudo cp deamon.json /etc/docker/
sudo systemctl daemon-reload
sudo systemctl restart docker
