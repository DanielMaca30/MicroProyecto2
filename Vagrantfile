# Vagrantfile (control-node)
Vagrant.configure("2") do |config|
  config.vm.define "control-node" do |cn|
    cn.vm.box = "bento/ubuntu-22.04"
    cn.vm.hostname = "control-node"
    cn.vm.network "private_network", ip: "192.168.56.10"

    cn.vm.provider "virtualbox" do |vb|
      vb.name = "control-node"
      vb.memory = 2048
      vb.cpus = 2
    end

    # Monta tu carpeta local dentro de la VM como /vagrant
    cn.vm.synced_folder ".", "/vagrant"

    # Instala Ansible y utilidades en la VM de control
    cn.vm.provision "shell", inline: <<-SHELL
      set -e
      sudo apt-get update -y
      sudo apt-get install -y software-properties-common curl unzip git python3-pip
      # Ansible
      sudo apt-get install -y ansible
      ansible --version || true
    SHELL
  end
end