#!/bin/bash

dnf install -y docker
systemctl enable --now docker
usermod -a -G docker ${user}

docker run -d --restart always --name shadowsocks \
  -e PASSWORD=${password} \
  -e METHOD=aes-256-gcm \
  -p ${port}:8388 \
  -p ${port}:8388/udp \
  shadowsocks/shadowsocks-libev