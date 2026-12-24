output "share_ids" {
  description = "Map of logical NFS share names to their TrueNAS NFS share IDs."
  value       = { for k, v in truenas_nfs_share.this : k => v.id }
}

output "share_paths" {
  description = "Map of logical NFS share names to their exported filesystem paths."
  value       = { for k, v in truenas_nfs_share.this : k => v.path }
}
