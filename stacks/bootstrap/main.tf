module "system" {
  source = "../../modules/system"

  general     = var.system_general
  ntp_servers = var.ntp_servers
  services    = var.services
  ssh_config  = var.ssh_config
}

module "iam" {
  source = "../../modules/iam"

  groups         = var.iam_groups
  users          = var.iam_users
  user_passwords = var.iam_user_passwords
  privileges     = var.iam_privileges
  api_keys       = var.iam_api_keys
}

module "datasets" {
  source = "../../modules/datasets"

  datasets = var.datasets
  zvols    = var.zvols
}

module "shares_nfs" {
  source = "../../modules/shares-nfs"

  config = var.nfs_config
  shares = var.nfs_shares

  depends_on = [module.datasets]
}

module "shares_smb" {
  source = "../../modules/shares-smb"

  config = var.smb_config
  shares = var.smb_shares

  depends_on = [module.datasets]
}

module "data_protection" {
  source = "../../modules/data-protection"

  snapshot_tasks = var.snapshot_tasks
  scrub_tasks    = var.scrub_tasks

  depends_on = [module.datasets]
}
