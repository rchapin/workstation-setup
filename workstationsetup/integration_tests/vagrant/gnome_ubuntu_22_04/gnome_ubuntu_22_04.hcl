variable "version" {
  type    = string
  default = ""
}

locals { timestamp = regex_replace(timestamp(), "[- TZ:]", "") }

source "vagrant" "gnome_ubuntu_22_04" {
  add_force    = true
  communicator = "ssh"
  provider     = "virtualbox"
  source_path  = "ubuntu/jammy64"
}

build {
  sources = ["source.vagrant.gnome_ubuntu_22_04"]

  provisioner "file" {
    source      = "id_rsa.pub"
    destination = "/var/tmp/id_rsa.pub"
  }
  provisioner "shell" {
    execute_command = "echo 'vagrant' | {{.Vars}} sudo -S -E bash '{{.Path}}'"
    script          = "provision.sh"
  }
}
