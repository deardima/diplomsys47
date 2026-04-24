# target group
resource "yandex_alb_target_group" "target_group_webservers" {
  name = "target-group-webservers"

  target {
    subnet_id  = yandex_vpc_subnet.subnet_a.id
    ip_address = yandex_compute_instance.web-1.network_interface.0.ip_address
  }

  target {
    subnet_id    = yandex_vpc_subnet.subnet_b.id
    ip_address   = yandex_compute_instance.web-2.network_interface.0.ip_address
  }
}

# backend group
resource "yandex_alb_backend_group" "backend_group_websrevers" {
    name = "backend-group-webservers"
    http_backend {
        name             = "backand"
        weight           = 1
        port             = 80
        target_group_ids = [yandex_alb_target_group.target_group_webservers.id]
        load_balancing_config {
            panic_threshold = 90
        }
        healthcheck {
            timeout             = "10s"
            interval            = "2s"
            healthy_threshold   = 10
            unhealthy_threshold = 15
            http_healthcheck {
                path = "/"
            }

        }
        
    }
  
}

# http router
resource "yandex_alb_http_router" "http_router_webservers" {
    name = "http-router-webservers"
  
}

resource "yandex_alb_virtual_host" "virtual_host_webservers" {
    name           = "virtual-host-webservers"
    http_router_id = yandex_alb_http_router.http_router_webservers.id
    route {
        name = "virtual-host-gateway"
        http_route {
            http_route_action {
                backend_group_id = yandex_alb_backend_group.backend_group_websrevers.id
                timeout          = "60s"
            }
        }

    }
  
}
# load balancer
resource "yandex_alb_load_balancer" "load_balancer_webservers" {
    name               = "load-balancer-webservers"
    network_id         = yandex_vpc_network.network.id
    security_group_ids = [yandex_vpc_security_group.balancer_sg.id]
    allocation_policy {
        location {
            zone_id = "ru-central1-a"
            subnet_id = yandex_vpc_subnet.subnet_a.id
            
        }

    }

    listener {
    name = "load-balancer-listener"
    endpoint {
      address {
        external_ipv4_address {
        }
      }
      ports = [80]
    }
    http {
      handler {
        http_router_id = yandex_alb_http_router.http_router_webservers.id
      }
    }
 }
}
