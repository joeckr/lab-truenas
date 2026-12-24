output "ntp_server_ids" {
  description = "Map of configured NTP server addresses to their TrueNAS IDs."
  value       = { for k, v in truenas_ntp_server.this : k => v.id }
}

output "services" {
  description = "Map of managed TrueNAS services and their enabled/running state."
  value = {
    for k, v in truenas_service.this : k => {
      enabled = v.enabled
      running = v.running
    }
  }
}
