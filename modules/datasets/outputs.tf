output "dataset_mountpoints" {
  description = "Map of dataset names to their filesystem mountpoints (e.g. \"/mnt/tank/proxmox/iso\")."
  value       = { for k, v in truenas_dataset.this : k => v.mountpoint }
}

output "dataset_ids" {
  description = "Map of dataset names to their TrueNAS dataset IDs."
  value       = { for k, v in truenas_dataset.this : k => v.id }
}

output "zvol_ids" {
  description = "Map of zvol names to their TrueNAS zvol IDs."
  value       = { for k, v in truenas_zvol.this : k => v.id }
}
