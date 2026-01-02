#!/bin/bash
set -e

echo "=== Installation Prometheus + Alertmanager ==="

apt update -y
apt install -y wget tar

# Utilisateur Prometheus
useradd --no-create-home --shell /usr/sbin/nologin prometheus || true
useradd --no-create-home --shell /usr/sbin/nologin alertmanager || true

########################
# Prometheus
########################
cd /tmp
wget https://github.com/prometheus/prometheus/releases/download/v2.52.0/prometheus-2.52.0.linux-amd64.tar.gz
tar xvf prometheus-*.tar.gz

cp prometheus-*/prometheus /usr/local/bin/
cp prometheus-*/promtool /usr/local/bin/

chown prometheus:prometheus /usr/local/bin/prometheus /usr/local/bin/promtool
mkdir -p /var/lib/prometheus
chown -R prometheus:prometheus /var/lib/prometheus

# Service Prometheus
cat <<EOF > /etc/systemd/system/prometheus.service
[Unit]
Description=Prometheus
After=network.target

[Service]
User=prometheus
ExecStart=/usr/local/bin/prometheus \
  --config.file=/etc/prometheus/prometheus.yml \
  --storage.tsdb.path=/var/lib/prometheus

[Install]
WantedBy=multi-user.target
EOF

########################
# Alertmanager
########################
cd /tmp
wget https://github.com/prometheus/alertmanager/releases/download/v0.27.0/alertmanager-0.27.0.linux-amd64.tar.gz
tar xvf alertmanager-*.tar.gz

cp alertmanager-*/alertmanager /usr/local/bin/
chown alertmanager:alertmanager /usr/local/bin/alertmanager

cat <<EOF > /etc/systemd/system/alertmanager.service
[Unit]
Description=Alertmanager
After=network.target

[Service]
User=alertmanager
ExecStart=/usr/local/bin/alertmanager \
  --config.file=/etc/alertmanager/alertmanager.yml

[Install]
WantedBy=multi-user.target
EOF

mkdir -p /etc/alertmanager/data
chown -R alertmanager:alertmanager /etc/alertmanager

########################
# Démarrage
########################
systemctl daemon-reload
systemctl enable prometheus alertmanager
systemctl start prometheus alertmanager

echo "✅ Prometheus et Alertmanager READY"
