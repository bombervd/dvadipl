resource "yandex_alb_target_group" "nginxvmtarget" {
  name      = "nginxvmtarget"
  target {
    subnet_id  = yandex_vpc_subnet.develop_e.id
    ip_address = yandex_compute_instance.web1.network_interface.0.ip_address
  }
  target {
    subnet_id  = yandex_vpc_subnet.develop_a.id
    ip_address = yandex_compute_instance.web2.network_interface.0.ip_address
  }
}

resource "yandex_alb_backend_group" "nginxbackends" {
  http_backend {
    name   = "nginxbackend"
    port   = 80
    weight = 1
    target_group_ids = [
      yandex_alb_target_group.nginxvmtarget.id
    ]
    http2 = false
    load_balancing_config {
      mode                           = "ROUND_ROBIN"
      panic_threshold                = 0
      locality_aware_routing_percent = 0
      strict_locality                = false
    }
    healthcheck {
      timeout                 = "1s"
      interval                = "1s"
      healthcheck_port        = 80
      healthy_threshold       = 1
      unhealthy_threshold     = 1
      interval_jitter_percent = 0
      http_healthcheck {
        path  = "/"
        http2 = false
      }
    }
  }
  name = "nginxbackends"
}

resource "yandex_alb_http_router" "nginxrouter" {
  name      = "nginxrouter"
}

resource "yandex_alb_virtual_host" "nginxvhost" {
  http_router_id = yandex_alb_http_router.nginxrouter.id
  name           = "nginxvhost"
  route {
    name = "nginxroute"
    http_route {
      http_match {
        path {
          prefix = "/"
        }
      }
      http_route_action {
        backend_group_id = yandex_alb_backend_group.nginxbackends.id
        timeout          = "60s"
      }
    }
  }
}

resource "yandex_alb_load_balancer" "nginxbalancer" {
  allocation_policy {
    location {
      zone_id         = "ru-central1-d"
      subnet_id       = yandex_vpc_subnet.develop_d.id
      disable_traffic = false
    }
    location {
      zone_id         = "ru-central1-e"
      subnet_id       = yandex_vpc_subnet.develop_e.id
      disable_traffic = false
    }
  }
  listener {
    name = "nginxbalmanager"
    endpoint {
      ports = [
        80
      ]
      address {
        external_ipv4_address {
        }
      }
    }
    http {
      handler {
        http_router_id = yandex_alb_http_router.nginxrouter.id
      }
    }
  }
  log_options {
    disable = true
  }
  name       = "nginxbalancer"
  network_id = yandex_vpc_network.develop.id
  region_id  = "ru-central1"
  security_group_ids = [
    yandex_vpc_security_group.web_sg.id
  ]
}
