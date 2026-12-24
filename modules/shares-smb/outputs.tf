output "share_ids" {
  description = "Map of SMB share names to their TrueNAS SMB share IDs."
  value       = { for k, v in truenas_smb_share.this : k => v.id }
}

output "share_paths" {
  description = "Map of SMB share names to their backing filesystem paths."
  value       = { for k, v in truenas_smb_share.this : k => v.path }
}
