variable "groups" {
  description = "Map of TrueNAS local group names to their configuration."
  type = map(object({
    gid                    = optional(number)
    smb                    = optional(bool, false)
    sudo_commands          = optional(list(string))
    sudo_commands_nopasswd = optional(list(string))
  }))
  default = {}
}

variable "users" {
  description = "Map of TrueNAS local usernames to their configuration."
  type = map(object({
    full_name              = string
    uid                    = optional(number)
    email                  = optional(string)
    group                  = optional(number)
    group_name             = optional(string)
    group_create           = optional(bool, true)
    groups                 = optional(list(number))
    group_names            = optional(list(string), [])
    home                   = optional(string)
    home_mode              = optional(string)
    shell                  = optional(string)
    smb                    = optional(bool, false)
    locked                 = optional(bool, false)
    password_disabled      = optional(bool, false)
    ssh_password_enabled   = optional(bool, false)
    sshpubkey              = optional(string)
    sudo_commands          = optional(list(string))
    sudo_commands_nopasswd = optional(list(string))
    webshare               = optional(bool, false)
  }))
  default = {}
}

variable "user_passwords" {
  description = "Optional map of usernames to passwords (recommended: supply via TF_VAR_iam_user_passwords in ~/.mise/.env)."
  type        = map(string)
  default     = {}
  sensitive   = true
}

variable "privileges" {
  description = "Map of custom TrueNAS RBAC privilege names to their configuration."
  type = map(object({
    roles             = list(string)
    web_shell         = optional(bool, false)
    local_groups      = optional(list(number))
    local_group_names = optional(list(string), [])
    ds_groups         = optional(list(number))
  }))
  default = {}
}

variable "api_keys" {
  description = "Map of logical keys to TrueNAS API key configurations."
  type = map(object({
    name       = string
    username   = string
    expires_at = optional(string)
  }))
  default = {}
}
