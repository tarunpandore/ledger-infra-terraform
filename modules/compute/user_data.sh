#!/usr/bin/env bash
set -euo pipefail

apt-get update -y
apt-get install -y docker.io docker-compose-v2 nginx
systemctl enable --now docker
systemctl enable --now nginx
