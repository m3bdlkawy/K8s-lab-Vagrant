NUM_WORKERS   = 2
MASTER_IP     = "192.168.56.10"
WORKER_NET    = "192.168.56."
BASE_WORKER_IP = 20 # first worker = 192.168.56.20

Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"

  nodes = []

  # master
  nodes << {
    name: "k8s-master",
    ip:   MASTER_IP,
    cpu:  2,
    mem:  4096,
    role: "master"
  }

  # workers
  (1..NUM_WORKERS).each do |i|
    nodes << {
      name: "k8s-worker#{i}",
      ip:   "#{WORKER_NET}#{BASE_WORKER_IP + i - 1}",
      cpu:  2,
      mem:  2048,
      role: "worker"
    }
  end

  config.vm.provider "virtualbox" do |vb|
    vb.gui = false
  end

  nodes.each do |node|
    config.vm.define node[:name] do |node_config|
      node_config.vm.hostname = node[:name]
      node_config.vm.network "private_network", ip: node[:ip]

      node_config.vm.provider "virtualbox" do |vb|
        vb.name   = node[:name]
        vb.cpus   = node[:cpu]
        vb.memory = node[:mem]
      end

      node_config.vm.provision "shell", path: "provision/common.sh"

      if node[:role] == "master"
        node_config.vm.provision "shell", path: "provision/master.sh"
      else
        node_config.vm.provision "shell", path: "provision/worker.sh"
      end
    end
  end
end

