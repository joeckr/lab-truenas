resource "truenas_smb_config" "this" {
  count = var.config != null ? 1 : 0

  netbiosname      = var.config.netbiosname
  workgroup        = var.config.workgroup
  description      = var.config.description
  bindip           = var.config.bindip
  aapl_extensions  = var.config.aapl_extensions
  multichannel     = var.config.multichannel
  localmaster      = var.config.localmaster
  minimum_protocol = var.config.minimum_protocol
  encryption       = var.config.encryption
  ntlmv1_auth      = var.config.ntlmv1_auth
  guest            = var.config.guest
  admin_group      = var.config.admin_group
  smb_options      = var.config.smb_options
}

resource "truenas_smb_share" "this" {
  for_each = var.shares

  name              = each.key
  path              = each.value.path
  comment           = each.value.comment
  purpose           = each.value.purpose
  enabled           = each.value.enabled
  browsable         = each.value.browsable
  ro                = each.value.ro
  guestok           = each.value.guestok
  abe               = each.value.abe
  acl               = each.value.acl
  durablehandle     = each.value.durablehandle
  home              = each.value.home
  recyclebin        = each.value.recyclebin
  timemachine       = each.value.timemachine
  timemachine_quota = each.value.timemachine_quota
  hostsallow        = each.value.hostsallow
  hostsdeny         = each.value.hostsdeny
}
