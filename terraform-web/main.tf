terraform {
  required_providers {
    vagrant = {
      source  = "bmatcuk/vagrant"
      version = "~> 4.1.0"
    }
  }
}

# Sin bloque provider (o vacío); no uses "cwd"

resource "vagrant_vm" "web" {
  name            = "web-node"
  vagrantfile_dir = "${path.module}"  # aquí está el Vagrantfile de web-node
  # get_ports = true  # opcional
}