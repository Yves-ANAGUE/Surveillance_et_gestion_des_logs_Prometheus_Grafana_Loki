#!/bin/bash
set -e

apt update -y
apt install -y apt-transport-https wget software-properties-common

wget -q -O - https://packages.grafana.com/gpg.key | apt-key add -
add-apt-repository "deb https://packages.grafana.com/oss/deb stable main"
apt update -y
apt install -y grafana

systemctl enable grafana-server
systemctl start grafana-server
