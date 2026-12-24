resource "truenas_system_general" "this" {
  count = var.general != null ? 1 : 0

  timezone         = var.general.timezone
  kbdmap           = var.general.kbdmap
  ui_port          = var.general.ui_port
  ui_httpsport     = var.general.ui_httpsport
  ui_httpsredirect = var.general.ui_httpsredirect
  ui_address       = var.general.ui_address
  ui_v6address     = var.general.ui_v6address
  ui_allowlist     = var.general.ui_allowlist
  ui_consolemsg    = var.general.ui_consolemsg
  usage_collection = var.general.usage_collection
}

resource "truenas_ntp_server" "this" {
  for_each = var.ntp_servers

  address = each.key
  iburst  = each.value.iburst
  burst   = each.value.burst
  prefer  = each.value.prefer
  minpoll = each.value.minpoll
  maxpoll = each.value.maxpoll
  force   = each.value.force
}

resource "truenas_service" "this" {
  for_each = var.services

  name    = each.key
  enabled = each.value.enabled
  running = each.value.running
}

resource "truenas_ssh_config" "this" {
  count = var.ssh_config != null ? 1 : 0

  tcpport               = var.ssh_config.tcpport
  passwordauth          = var.ssh_config.passwordauth
  kerberosauth          = var.ssh_config.kerberosauth
  tcpfwd                = var.ssh_config.tcpfwd
  compression           = var.ssh_config.compression
  bindiface             = var.ssh_config.bindiface
  password_login_groups = var.ssh_config.password_login_groups
  sftp_log_facility     = var.ssh_config.sftp_log_facility
  sftp_log_level        = var.ssh_config.sftp_log_level
  options               = var.ssh_config.options
}
