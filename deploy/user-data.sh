#!/bin/bash
# EC2 User Data（Amazon Linux 2023）：第一次開機時安裝 Docker 並啟動網站
# 執行紀錄在主機的 /var/log/cloud-init-output.log
set -euxo pipefail

dnf install -y docker
systemctl enable --now docker

# 主機 80 port 對容器 8080 port
docker run -d --name agent-collab-site --restart unless-stopped \
  -p 80:8080 dailyhop/agent-collab-site:latest
