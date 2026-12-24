resource "truenas_nfs_config" "this" {
  count = var.config != null ? 1 : 0

  protocols         = var.config.protocols
  servers           = var.config.servers
  bindip            = var.config.bindip
  allow_nonroot     = var.config.allow_nonroot
  userd_manage_gids = var.config.userd_manage_gids
  v4_domain         = var.config.v4_domain
  v4_krb            = var.config.v4_krb
  mountd_port       = var.config.mountd_port
  rpclockd_port     = var.config.rpclockd_port
  rpcstatd_port     = var.config.rpcstatd_port
  rdma              = var.config.rdma
}

resource "truenas_nfs_share" "this" {
  for_each = var.shares

  path             = each.value.path
  comment          = each.value.comment
  enabled          = each.value.enabled
  hosts            = each.value.hosts
  networks         = each.value.networks
  ro               = each.value.ro
  maproot_user     = each.value.maproot_user
  maproot_group    = each.value.maproot_group
  mapall_user      = each.value.mapall_user
  mapall_group     = each.value.mapall_group
  security         = each.value.security
  expose_snapshots = each.value.expose_snapshots
}
