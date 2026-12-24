variable "config" {
  description = "Optional global SMB service configuration (leave null to keep TrueNAS defaults)."
  type = object({
    netbiosname      = optional(string)
    workgroup        = optional(string)
    description      = optional(string)
    bindip           = optional(list(string))
    aapl_extensions  = optional(bool)
    multichannel     = optional(bool)
    localmaster      = optional(bool)
    minimum_protocol = optional(string)
    encryption       = optional(string)
    ntlmv1_auth      = optional(bool)
    guest            = optional(string)
    admin_group      = optional(string)
    smb_options      = optional(string)
  })
  default = null
}

variable "shares" {
  description = "Map of SMB share names to their configuration."
  type = map(object({
    path              = string
    comment           = optional(string)
    purpose           = optional(string)
    enabled           = optional(bool, true)
    browsable         = optional(bool, true)
    ro                = optional(bool, false)
    guestok           = optional(bool, false)
    abe               = optional(bool)
    acl               = optional(bool)
    durablehandle     = optional(bool)
    home              = optional(bool)
    recyclebin        = optional(bool)
    timemachine       = optional(bool)
    timemachine_quota = optional(number)
    hostsallow        = optional(list(string))
    hostsdeny         = optional(list(string))
  }))
  default = {}
}
