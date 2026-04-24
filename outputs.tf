
output "web_private_ips" {
  value = yandex_compute_instance.web[*].network_interface[0].ip_address
}

output "zabbix_private_ip" {
  value = yandex_compute_instance.zabbix.network_interface[0].ip_address
}

output "elastic_private_ip" {
  value = yandex_compute_instance.elastic.network_interface[0].ip_address
}

output "kibana_private_ip" {
  value = yandex_compute_instance.kibana.network_interface[0].ip_address
}

output "bastion_public_ip" {
  value = yandex_compute_instance.bastion.network_interface[0].nat_ip_address
}
