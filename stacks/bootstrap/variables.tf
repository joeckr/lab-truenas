variable "truenas_endpoint" {
  description = "TrueNAS WebSocket API endpoint URL (optional; defaults to TRUENAS_ENDPOINT env var, e.g. \"wss://192.168.1.20/api/current\")."
  type        = string
  default     = null
}

variable "truenas_api_key" {
  description = "TrueNAS API key (optional; defaults to TRUENAS_API_KEY env var)."
  type        = string
  default     = null
  sensitive   = true
}

variable "truenas_username" {
  description = "TrueNAS username associated with the API key for SCRAM-SHA-512 auth (optional; defaults to TRUENAS_USERNAME env var)."
  type        = string
  default     = null
}

variable "truenas_insecure" {
  description = "Skip TLS certificate verification for self-signed TrueNAS certificates."
  type        = bool
  default     = null
}

variable "truenas_ca_cert" {
  description = "PEM-encoded CA certificate for verifying the TrueNAS TLS certificate (optional)."
  type        = string
  default     = null
}

# -----------------------------------------------------------------------------
# System: General Settings, NTP, Core Services, and SSH Hardening
# -----------------------------------------------------------------------------

variable "system_general" {
  description = "Optional TrueNAS general system settings (timezone, Web UI ports/redirect, telemetry)."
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
  description = "Map of TrueNAS service names (e.g. \"nfs\", \"cifs\", \"ssh\") to their desired enabled/running state."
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

# -----------------------------------------------------------------------------
# IAM: Groups, Users, RBAC Privileges, and API Keys
# -----------------------------------------------------------------------------

variable "iam_groups" {
  description = "Map of TrueNAS local group names to their configuration."
  type = map(object({
    gid                    = optional(number)
    smb                    = optional(bool, false)
    sudo_commands          = optional(list(string))
    sudo_commands_nopasswd = optional(list(string))
  }))
  default = {}
}

variable "iam_users" {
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

variable "iam_user_passwords" {
  description = "Optional map of usernames to passwords (recommended: set TF_VAR_iam_user_passwords in ~/.mise/.env)."
  type        = map(string)
  default     = {}
  sensitive   = true
}

variable "iam_privileges" {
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

variable "iam_api_keys" {
  description = "Map of logical keys to TrueNAS API key configurations."
  type = map(object({
    name       = string
    username   = string
    expires_at = optional(string)
  }))
  default = {}
}

# -----------------------------------------------------------------------------
# Storage: ZFS Datasets and Zvols
# -----------------------------------------------------------------------------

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

# -----------------------------------------------------------------------------
# Shares: NFS and SMB
# -----------------------------------------------------------------------------

variable "nfs_config" {
  description = "Optional global NFS service configuration."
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

variable "nfs_shares" {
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

variable "smb_config" {
  description = "Optional global SMB service configuration."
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

variable "smb_shares" {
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

# -----------------------------------------------------------------------------
# Data Protection: Periodic Snapshots and Pool Scrubs
# -----------------------------------------------------------------------------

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
