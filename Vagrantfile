Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"

  ################################ PROMETHEUS ################################
  config.vm.define "prometheus" do |p|
    p.vm.hostname = "prometheus"
    p.vm.network "private_network", ip: "192.168.56.11"
    p.vm.network "forwarded_port", guest: 9090, host: 9090
    p.vm.network "forwarded_port", guest: 9093, host: 9093
    p.vm.synced_folder "./prometheus", "/etc/prometheus"
    p.vm.synced_folder "./alertmanager", "/etc/alertmanager"
    p.vm.provision "shell", path: "provision-scripts/prometheus.sh"
    p.vm.provider "virtualbox" do |vb|
      vb.memory = 2048
    end
  end

  ################################ GRAFANA ################################
  config.vm.define "grafana" do |g|
    g.vm.hostname = "grafana"
    g.vm.network "private_network", ip: "192.168.56.12"
    g.vm.network "forwarded_port", guest: 3000, host: 3000
    g.vm.synced_folder "./grafana/provisioning", "/etc/grafana/provisioning"
    g.vm.provision "shell", path: "provision-scripts/grafana.sh"
    g.vm.provider "virtualbox" do |vb|
      vb.memory = 1536
    end
  end

  ################################ LOKI SERVER ################################
  config.vm.define "loki" do |l|
    l.vm.hostname = "loki"
    l.vm.network "private_network", ip: "192.168.56.13"
    l.vm.synced_folder "./loki", "/etc/loki"
    l.vm.provision "shell", path: "provision-scripts/loki.sh"
    l.vm.provider "virtualbox" do |vb|
      vb.memory = 1536
    end
  end

  ################################ NODE 1 ################################
  config.vm.define "node1" do |n|
    n.vm.hostname = "node1"
    n.vm.network "private_network", ip: "192.168.56.21"
    n.vm.provision "shell", path: "provision-scripts/node.sh"
    n.vm.provision "shell", path: "provision-scripts/promtail.sh"
  end

  ################################ NODE 2 ################################
  config.vm.define "node2" do |n|
    n.vm.hostname = "node2"
    n.vm.network "private_network", ip: "192.168.56.22"
    n.vm.provision "shell", path: "provision-scripts/node.sh"
    n.vm.provision "shell", path: "provision-scripts/promtail.sh"
  end
end
