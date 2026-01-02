#!/bin/bash

apt update -y
apt install -y wget unzip

useradd --system loki || true

wget https://github.com/grafana/loki/releases/download/v2.9.0/loki-linux-amd64.zip
unzip loki-linux-amd64.zip
mv loki-linux-amd64 /usr/local/bin/loki
chmod +x /usr/local/bin/loki

cat <<EOF >/etc/systemd/system/loki.service
[Unit]
Description=Loki Log Aggregation
After=network.target

[Service]
ExecStart=/usr/local/bin/loki --config.file=/etc/loki/loki-config.yml
Restart=always

[Install]
WantedBy=multi-user.target
EOF

mkdir -p /tmp/loki/index
mkdir -p /tmp/loki/cache
mkdir -p /tmp/loki/chunks
chown -R loki:loki /tmp/loki

systemctl daemon-reload
systemctl enable loki
systemctl start loki
