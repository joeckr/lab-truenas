variable "datasets" {
  description = "Map of full ZFS dataset names (e.g. \"tank/proxmox/iso\") to their configuration."
  type = map(object({
    comments                = optional(string)
    compression             = optional(string)
    atime                   = optional(string)
    sync                    = optional(string)
    recordsize              = optional(string)
    quota                   = optional(number)
    refquota                = optional(number)
    reservation             = optional(number)
    refreservation          = optional(number)
    share_type              = optional(string)
    acltype                 = optional(string)
    aclmode                 = optional(string)
    readonly                = optional(string)
    exec                    = optional(string)
    snapdir                 = optional(string)
    copies                  = optional(number)
    dedup                   = optional(string)
    encryption              = optional(bool)
    inherit_encryption      = optional(bool)
    encryption_generate_key = optional(bool)
    encryption_algorithm    = optional(string)
    force_destroy           = optional(bool, false)
  }))
  default = {}
}

variable "zvols" {
  description = "Map of full ZFS zvol names (e.g. \"tank/block/vm-disk\") to their configuration."
  type = map(object({
    volsize                 = number
    volblocksize            = optional(number)
    sparse                  = optional(bool, true)
    comments                = optional(string)
    compression             = optional(string)
    sync                    = optional(string)
    readonly                = optional(string)
    copies                  = optional(number)
    dedup                   = optional(string)
    reservation             = optional(number)
    refreservation          = optional(number)
    snapdev                 = optional(string)
    encryption              = optional(bool)
    inherit_encryption      = optional(bool)
    encryption_generate_key = optional(bool)
    encryption_algorithm    = optional(string)
    force_destroy           = optional(bool, false)
  }))
  default = {}
}
