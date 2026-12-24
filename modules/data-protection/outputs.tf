output "snapshot_task_ids" {
  description = "Map of logical periodic snapshot task names to their TrueNAS task IDs."
  value       = { for k, v in truenas_periodic_snapshot_task.this : k => v.id }
}

output "scrub_task_ids" {
  description = "Map of logical scrub task names to their TrueNAS task IDs."
  value       = { for k, v in truenas_scrub_task.this : k => v.id }
}
