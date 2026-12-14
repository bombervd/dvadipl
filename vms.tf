

#считываем данные об образе ОС
data "yandex_compute_image" "ubuntu-2604-lts-oslogin" {
  family = "ubuntu-2604-lts-oslogin"
}

resource "yandex_compute_instance" "bastion" {
  name        = "bastion-${var.flow}" #Имя ВМ в облачной консоли
  hostname    = "bastion-${var.flow}" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id = "standard-v3"
  zone        = "ru-central1-d" #зона ВМ должна совпадать с зоной subnet!!!

  resources {
    cores         = 2
    memory        = 1
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu-2604-lts-oslogin.image_id
      type     = "network-hdd"
      size     = 10
    }
  }

  metadata = {
    user-data          = file("./cloud-init.yml")
    serial-port-enable = 1
  }

  #scheduling_policy { preemptible = true }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop_d.id #зона ВМ должна совпадать с зоной subnet!!!
    nat                = true
    security_group_ids = [yandex_vpc_security_group.LAN.id, yandex_vpc_security_group.bastion.id]
  }
}

resource "yandex_compute_instance" "zabser" {
  name        = "zabser-${var.flow}" #Имя ВМ в облачной консоли
  hostname    = "zabser-${var.flow}" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id = "standard-v3"
  zone        = "ru-central1-a" #зона ВМ должна совпадать с зоной subnet!!!

  resources {
    cores         = 2
    memory        = 4
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu-2604-lts-oslogin.image_id
      type     = "network-hdd"
      size     = 10
    }
  }

  metadata = {
    user-data          = file("./cloud-init.yml")
    serial-port-enable = 1
  }

  #scheduling_policy { preemptible = true }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop_a.id #зона ВМ должна совпадать с зоной subnet!!!
    nat                = true
    security_group_ids = [yandex_vpc_security_group.LAN.id, yandex_vpc_security_group.zabsec.id]
  }
}

resource "yandex_compute_instance" "elastic" {
  name        = "elastic-${var.flow}" #Имя ВМ в облачной консоли
  hostname    = "elastic-${var.flow}" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id = "standard-v3"
  zone        = "ru-central1-e" #зона ВМ должна совпадать с зоной subnet!!!

  resources {
    cores         = 2
    memory        = 4
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu-2604-lts-oslogin.image_id
      type     = "network-hdd"
      size     = 10
    }
  }

  metadata = {
    user-data          = file("./cloud-init.yml")
    serial-port-enable = 1
  }

  #scheduling_policy { preemptible = true }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop_e.id #зона ВМ должна совпадать с зоной subnet!!!
    nat                = false
    security_group_ids = [yandex_vpc_security_group.LAN.id]
  }
}

resource "yandex_compute_instance" "ikibana" {
  name        = "ikibana-${var.flow}" #Имя ВМ в облачной консоли
  hostname    = "ikibana-${var.flow}" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id = "standard-v3"
  zone        = "ru-central1-d" #зона ВМ должна совпадать с зоной subnet!!!

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu-2604-lts-oslogin.image_id
      type     = "network-hdd"
      size     = 10
    }
  }

  metadata = {
    user-data          = file("./cloud-init.yml")
    serial-port-enable = 1
  }

  #scheduling_policy { preemptible = true }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop_d.id #зона ВМ должна совпадать с зоной subnet!!!
    nat                = true
    security_group_ids = [yandex_vpc_security_group.LAN.id, yandex_vpc_security_group.ikibana.id]
  }
}

resource "yandex_compute_instance" "web1" {
  name        = "nginx-vm1-${var.flow}" #Имя ВМ в облачной консоли
  hostname    = "nginx-vm1-${var.flow}" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id = "standard-v3"
  zone        = "ru-central1-e" #зона ВМ должна совпадать с зоной subnet!!!


  resources {
    cores         = 2
    memory        = 1
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu-2604-lts-oslogin.image_id
      type     = "network-hdd"
      size     = 10
    }
  }

  metadata = {
    user-data          = file("./cloud-init.yml")
    serial-port-enable = 1
  }

  #scheduling_policy { preemptible = true }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop_e.id
    nat                = false
    security_group_ids = [yandex_vpc_security_group.LAN.id]
  }
}


resource "yandex_compute_instance" "web2" {
  name        = "nginx-vm2-${var.flow}" #Имя ВМ в облачной консоли
  hostname    = "nginx-vm2-${var.flow}" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id = "standard-v3"
  zone        = "ru-central1-a" #зона ВМ должна совпадать с зоной subnet!!!

  resources {
    cores         = 2
    memory        = 1
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu-2604-lts-oslogin.image_id
      type     = "network-hdd"
      size     = 10
    }
  }

  metadata = {
    user-data          = file("./cloud-init.yml")
    serial-port-enable = 1
  }

  #scheduling_policy { preemptible = true }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop_a.id
    nat                = false
    security_group_ids = [yandex_vpc_security_group.LAN.id]

  }
}



resource "local_file" "inventory" {
  content  = <<-XYZ

  [bastion]
  ${yandex_compute_instance.bastion.network_interface.0.nat_ip_address}
  
  [zabbix_nat]
  ${yandex_compute_instance.zabser.network_interface.0.nat_ip_address}

  [ikibana_nat]
  ${yandex_compute_instance.ikibana.network_interface.0.nat_ip_address}

  [webservers]
  ${yandex_compute_instance.web1.fqdn}
  ${yandex_compute_instance.web2.fqdn}
  
  [zabbix]
  ${yandex_compute_instance.zabser.fqdn}
  
  [elastic]
  ${yandex_compute_instance.elastic.fqdn}

  [ikibana]
  ${yandex_compute_instance.ikibana.fqdn}

  [webservers:vars]
  ansible_ssh_common_args='-o ProxyCommand="ssh -W %h:%p -q ${var.flow}@${yandex_compute_instance.bastion.network_interface.0.nat_ip_address}"'

  [zabbix:vars]
  ansible_ssh_common_args='-o ProxyCommand="ssh -W %h:%p -q ${var.flow}@${yandex_compute_instance.bastion.network_interface.0.nat_ip_address}"'

  [elastic:vars]
  ansible_ssh_common_args='-o ProxyCommand="ssh -W %h:%p -q ${var.flow}@${yandex_compute_instance.bastion.network_interface.0.nat_ip_address}"'

  [ikibana:vars]
  ansible_ssh_common_args='-o ProxyCommand="ssh -W %h:%p -q ${var.flow}@${yandex_compute_instance.bastion.network_interface.0.nat_ip_address}"'


  XYZ
  filename = "./hosts.ini"
}

