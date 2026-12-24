output "group_ids" {
  description = "Map of created group names to their TrueNAS group IDs."
  value       = { for k, v in truenas_group.this : k => v.id }
}

output "user_ids" {
  description = "Map of created usernames to their TrueNAS user IDs."
  value       = { for k, v in truenas_user.this : k => v.id }
}

output "privilege_ids" {
  description = "Map of created privilege names to their TrueNAS privilege IDs."
  value       = { for k, v in truenas_privilege.this : k => v.id }
}

output "api_key_ids" {
  description = "Map of logical API key names to their TrueNAS API key IDs."
  value       = { for k, v in truenas_api_key.this : k => v.id }
}

output "api_key_values" {
  description = "Map of logical API key names to their secret key values."
  value       = { for k, v in truenas_api_key.this : k => v.key }
  sensitive   = true
}
