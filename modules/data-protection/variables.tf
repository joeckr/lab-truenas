variable "snapshot_tasks" {
  description = "Map of logical periodic ZFS snapshot task names to their configuration."
  type = map(object({
    dataset        = string
    recursive      = optional(bool, true)
    exclude        = optional(list(string))
    lifetime_value = number
    lifetime_unit  = string
    naming_schema  = optional(string, "auto-%Y-%m-%d_%H-%M")
    allow_empty    = optional(bool, true)
    enabled        = optional(bool, true)
    schedule = object({
      minute = string
      hour   = string
      dom    = string
      month  = string
      dow    = string
      begin  = optional(string)
      end    = optional(string)
    })
  }))
  default = {}
}

variable "scrub_tasks" {
  description = "Map of logical ZFS pool scrub task names to their configuration."
  type = map(object({
    pool_name   = string
    description = optional(string)
    threshold   = optional(number, 35)
    enabled     = optional(bool, true)
    schedule = optional(object({
      minute = string
      hour   = string
      dom    = string
      month  = string
      dow    = string
    }))
  }))
  default = {}
}
