# Группы безопасности(firewall)

resource "yandex_vpc_security_group" "bastion_sg" {
  name       = "bastion-sg"
  network_id = yandex_vpc_network.network.id
  ingress {
    description    = "Allow 0.0.0.0/0"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 22
  }

  egress {
    description    = "Permit ANY"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 0
    to_port        = 65535
  }

}


resource "yandex_vpc_security_group" "LAN" {
  name       = "LAN-Secure-Group"
  description = "secure group for internal"
  network_id = yandex_vpc_network.network.id
  ingress {
    description    = "Allow 10.0.0.0/8"
    protocol       = "ANY"
    v4_cidr_blocks = ["10.0.0.0/8"]
    from_port      = 0
    to_port        = 65535
  }
  egress {
    description    = "Permit ANY"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 0
    to_port        = 65535
  }

}

resource "yandex_vpc_security_group" "web_sg" {
  name       = "WEB-Secure-Group"
  network_id = yandex_vpc_network.network.id


  ingress {
    description    = "Allow HTTPS"
    protocol       = "TCP"
    port           = 443
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description    = "Allow HTTP"
    protocol       = "TCP"
    port           = 80
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

# Группа безопасности для балансировщика: balancer L7
resource "yandex_vpc_security_group" "balancer_sg" {
  name       = "Balancer-Secure-Group"
  network_id = yandex_vpc_network.network.id


  ingress {
    description       = "Helth Check"
    protocol          = "TCP"
    predefined_target = "loadbalancer_healthchecks"
  }
  ingress {
    description       = "Allow HTTP"
    protocol          = "TCP"
    port              = 80
    v4_cidr_blocks    = ["0.0.0.0/0"]
  }
  egress {
    description       = "Permit ANY"
    protocol          = "ANY"
    v4_cidr_blocks    = ["0.0.0.0/0"]
    from_port         = 0
    to_port           = 65535
  }
}

# Группа безлопаности для elasticsearch
resource "yandex_vpc_security_group" "elasticsearch_sg" {
  name       = "elasticsearch-sg"
  network_id = yandex_vpc_network.network.id
  ingress {
    description    = "Allow 10.0.0.0/8"
    protocol       = "TCP"
    v4_cidr_blocks = ["10.0.0.0/8"]
    port           = 22
  }
  # Порт для elasticsearch 
  ingress {
    description    = "Allow 10.0.0.0/8"
    protocol       = "TCP"
    v4_cidr_blocks = ["10.0.0.0/8"]
    port           = 9200
  }

# Порт для kibana
  ingress {
    description    = "Allow 0.0.0.0/0"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 5601
  }


  egress {
    description    = "Permit ANY"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 0
    to_port        = 65535
  }

}

# Группа безопасности для Kibana
resource "yandex_vpc_security_group" "kibana_sg" {
  name       = "kibana-sg"
  network_id = yandex_vpc_network.network.id
  ingress {
    description    = "Allow 10.0.0.0/8"
    protocol       = "TCP"
    v4_cidr_blocks = ["10.0.0.0/8"]
    port           = 22
  }
  # Порт для kibana 
  ingress {
    description    = "Allow 0.0.0.0/0"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 5601
  }
 # Порт для elasticsearch 
  ingress {
    description    = "Allow 10.0.0.0/8"
    protocol       = "TCP"
    v4_cidr_blocks = ["10.0.0.0/8"]
    port           = 9200
  }


  egress {
    description    = "Permit ANY"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 0
    to_port        = 65535
  }

}

# Группа безопасности для Zabbix

resource "yandex_vpc_security_group" "zabbix_sg" {
  name       = "zabbix-sg"
  description = "secure group for zabbix"
  network_id = yandex_vpc_network.network.id
  ingress {
    description    = "Allow 10.0.0.0/8"
    protocol       = "TCP"
    v4_cidr_blocks = ["10.0.0.0/8"]
    port           = 22
   
  }

  ingress {
    description    = "Allow 10.0.0.0/8"
    protocol       = "TCP"
    v4_cidr_blocks = ["10.0.0.0/8"]
    port           = 10050
   
  }  

  ingress {
    description    = "Allow 0.0.0.0/0"
    protocol       = "TCP"
    v4_cidr_blocks = ["0.0.0.0/0"]
    port           = 80
   
  }
  
  egress {
    description    = "Permit ANY"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
    from_port      = 0
    to_port        = 65535
  }

}