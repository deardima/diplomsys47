resource "local_file" "inventory" {
  content  = <<-XYZ
  [bastion]
  ${yandex_compute_instance.bastion.network_interface.0.nat_ip_address}
  ${yandex_compute_instance.bastion.fqdn}

  [balancer]
  ${yandex_alb_load_balancer.load_balancer_webservers.listener.0.endpoint.0.address.0.external_ipv4_address.0.address}

  [webservers]
  ${yandex_compute_instance.web-1.fqdn}
  ${yandex_compute_instance.web-2.fqdn}
  
  [elastic]
  ${yandex_compute_instance.elastic.network_interface.0.ip_address}

  [kibana]
  ${yandex_compute_instance.kibana.network_interface.0.ip_address}

  [zabbix]
   ${yandex_compute_instance.zabbix.network_interface.0.ip_address}

  [public_resources]
  http://${yandex_alb_load_balancer.load_balancer_webservers.listener[0].endpoint[0].address[0].external_ipv4_address[0].address}
  http://${yandex_compute_instance.kibana.network_interface.0.nat_ip_address}:5601
  http://${yandex_compute_instance.zabbix.network_interface.0.nat_ip_address}/zabbix

  [all:vars]
    ansible_ssh_common_args='-o ProxyCommand="ssh -p 22 -W %h:%p -q yc-user@${yandex_compute_instance.bastion.network_interface.0.nat_ip_address}"'
  XYZ
  filename = "./hosts.ini"

  


}