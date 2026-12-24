variable "general" {
  description = "Optional TrueNAS general system settings (timezone, Web UI ports/redirect, telemetry). Set to null to leave unmanaged."
  type = object({
    timezone         = optional(string)
    kbdmap           = optional(string)
    ui_port          = optional(number)
    ui_httpsport     = optional(number)
    ui_httpsredirect = optional(bool)
    ui_address       = optional(list(string))
    ui_v6address     = optional(list(string))
    ui_allowlist     = optional(list(string))
    ui_consolemsg    = optional(bool)
    usage_collection = optional(bool)
  })
  default = null
}

variable "ntp_servers" {
  description = "Map of NTP server hostnames or IPs to their configuration."
  type = map(object({
    iburst  = optional(bool, true)
    burst   = optional(bool, false)
    prefer  = optional(bool, false)
    minpoll = optional(number, 6)
    maxpoll = optional(number, 10)
    force   = optional(bool, false)
  }))
  default = {}
}

variable "services" {
  description = "Map of TrueNAS service names (e.g. \"nfs\", \"cifs\", \"ssh\", \"iscsitarget\") to their desired enabled/running state."
  type = map(object({
    enabled = optional(bool, true)
    running = optional(bool, true)
  }))
  default = {}
}

variable "ssh_config" {
  description = "Optional SSH daemon configuration (leave null to keep TrueNAS defaults)."
  type = object({
    tcpport               = optional(number, 22)
    passwordauth          = optional(bool, false)
    kerberosauth          = optional(bool, false)
    tcpfwd                = optional(bool, false)
    compression           = optional(bool, false)
    bindiface             = optional(list(string))
    password_login_groups = optional(list(string))
    sftp_log_facility     = optional(string)
    sftp_log_level        = optional(string)
    options               = optional(string)
  })
  default = null
}
