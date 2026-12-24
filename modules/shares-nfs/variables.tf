variable "config" {
  description = "Optional global NFS service configuration (leave null to keep TrueNAS defaults)."
  type = object({
    protocols         = optional(list(string))
    servers           = optional(number)
    bindip            = optional(list(string))
    allow_nonroot     = optional(bool)
    userd_manage_gids = optional(bool)
    v4_domain         = optional(string)
    v4_krb            = optional(bool)
    mountd_port       = optional(number)
    rpclockd_port     = optional(number)
    rpcstatd_port     = optional(number)
    rdma              = optional(bool)
  })
  default = null
}

variable "shares" {
  description = "Map of logical NFS share names to their export configuration."
  type = map(object({
    path             = string
    comment          = optional(string)
    enabled          = optional(bool, true)
    hosts            = optional(list(string))
    networks         = optional(list(string))
    ro               = optional(bool, false)
    maproot_user     = optional(string)
    maproot_group    = optional(string)
    mapall_user      = optional(string)
    mapall_group     = optional(string)
    security         = optional(list(string))
    expose_snapshots = optional(bool)
  }))
  default = {}
}
