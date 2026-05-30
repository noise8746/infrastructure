output "subnet_ids" {
  description = "Map of subnet IDs by zone"
  value = {
    for zone, subnet in data.yandex_vpc_subnet.subnets : zone => subnet.id
  }
}

output "network_id" {
  description = "ID of the default network (may be needed for advanced configurations)"
  value = data.yandex_vpc_network.default.id
}
