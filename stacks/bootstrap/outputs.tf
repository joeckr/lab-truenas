output "system" {
  description = "Configured NTP server IDs and managed TrueNAS service states."
  value = {
    ntp_servers = module.system.ntp_server_ids
    services    = module.system.services
  }
}

output "iam" {
  description = "Created TrueNAS IAM groups, users, privileges, and API key IDs."
  value = {
    groups      = module.iam.group_ids
    users       = module.iam.user_ids
    privileges  = module.iam.privilege_ids
    api_key_ids = module.iam.api_key_ids
  }
}

output "iam_api_key_values" {
  description = "Sensitive API key secrets for created IAM keys (view with: tofu -chdir=stacks/bootstrap output -json iam_api_key_values)."
  value       = module.iam.api_key_values
  sensitive   = true
}

output "datasets" {
  description = "Created ZFS dataset mountpoints and zvol IDs."
  value = {
    mountpoints = module.datasets.dataset_mountpoints
    zvol_ids    = module.datasets.zvol_ids
  }
}

output "nfs_shares" {
  description = "Configured NFS share IDs and exported paths."
  value = {
    ids   = module.shares_nfs.share_ids
    paths = module.shares_nfs.share_paths
  }
}

output "smb_shares" {
  description = "Configured SMB share IDs and backing paths."
  value = {
    ids   = module.shares_smb.share_ids
    paths = module.shares_smb.share_paths
  }
}

output "data_protection" {
  description = "Configured periodic snapshot task IDs and pool scrub task IDs."
  value = {
    snapshot_tasks = module.data_protection.snapshot_task_ids
    scrub_tasks    = module.data_protection.scrub_task_ids
  }
}
