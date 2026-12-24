# TrueNAS Bootstrap Stack

Root OpenTofu stack for bootstrapping and managing a TrueNAS SCALE machine from a fresh Day-0 installation.

## Usage

1. Complete the [Day-0 Prerequisites](../../docs/prerequisites.md) and ensure `TRUENAS_ENDPOINT` and `TRUENAS_API_KEY` are set in `~/.mise/.env` (or exported in your shell).
2. Copy the example variables file and customize your datasets, shares, IAM, and data protection tasks:

   ```bash
   cp stacks/bootstrap/terraform.tfvars.example stacks/bootstrap/terraform.tfvars
   ```

3. Initialize, review the plan, and apply:

   ```bash
   mise run tofu-init
   mise run tofu-plan
   mise run tofu-apply
   ```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6.0 |
| <a name="requirement_truenas"></a> [truenas](#requirement\_truenas) | ~> 1.11 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_data_protection"></a> [data\_protection](#module\_data\_protection) | ../../modules/data-protection | n/a |
| <a name="module_datasets"></a> [datasets](#module\_datasets) | ../../modules/datasets | n/a |
| <a name="module_iam"></a> [iam](#module\_iam) | ../../modules/iam | n/a |
| <a name="module_shares_nfs"></a> [shares\_nfs](#module\_shares\_nfs) | ../../modules/shares-nfs | n/a |
| <a name="module_shares_smb"></a> [shares\_smb](#module\_shares\_smb) | ../../modules/shares-smb | n/a |
| <a name="module_system"></a> [system](#module\_system) | ../../modules/system | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_datasets"></a> [datasets](#input\_datasets) | Map of full ZFS dataset names (e.g. "tank/proxmox/iso") to their configuration. | <pre>map(object({<br/>    comments                = optional(string)<br/>    compression             = optional(string)<br/>    atime                   = optional(string)<br/>    sync                    = optional(string)<br/>    recordsize              = optional(string)<br/>    quota                   = optional(number)<br/>    refquota                = optional(number)<br/>    reservation             = optional(number)<br/>    refreservation          = optional(number)<br/>    share_type              = optional(string)<br/>    acltype                 = optional(string)<br/>    aclmode                 = optional(string)<br/>    readonly                = optional(string)<br/>    exec                    = optional(string)<br/>    snapdir                 = optional(string)<br/>    copies                  = optional(number)<br/>    dedup                   = optional(string)<br/>    encryption              = optional(bool)<br/>    inherit_encryption      = optional(bool)<br/>    encryption_generate_key = optional(bool)<br/>    encryption_algorithm    = optional(string)<br/>    force_destroy           = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_iam_api_keys"></a> [iam\_api\_keys](#input\_iam\_api\_keys) | Map of logical keys to TrueNAS API key configurations. | <pre>map(object({<br/>    name       = string<br/>    username   = string<br/>    expires_at = optional(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_iam_groups"></a> [iam\_groups](#input\_iam\_groups) | Map of TrueNAS local group names to their configuration. | <pre>map(object({<br/>    gid                    = optional(number)<br/>    smb                    = optional(bool, false)<br/>    sudo_commands          = optional(list(string))<br/>    sudo_commands_nopasswd = optional(list(string))<br/>  }))</pre> | `{}` | no |
| <a name="input_iam_privileges"></a> [iam\_privileges](#input\_iam\_privileges) | Map of custom TrueNAS RBAC privilege names to their configuration. | <pre>map(object({<br/>    roles             = list(string)<br/>    web_shell         = optional(bool, false)<br/>    local_groups      = optional(list(number))<br/>    local_group_names = optional(list(string), [])<br/>    ds_groups         = optional(list(number))<br/>  }))</pre> | `{}` | no |
| <a name="input_iam_user_passwords"></a> [iam\_user\_passwords](#input\_iam\_user\_passwords) | Optional map of usernames to passwords (recommended: set TF\_VAR\_iam\_user\_passwords in ~/.mise/.env). | `map(string)` | `{}` | no |
| <a name="input_iam_users"></a> [iam\_users](#input\_iam\_users) | Map of TrueNAS local usernames to their configuration. | <pre>map(object({<br/>    full_name              = string<br/>    uid                    = optional(number)<br/>    email                  = optional(string)<br/>    group                  = optional(number)<br/>    group_name             = optional(string)<br/>    group_create           = optional(bool, true)<br/>    groups                 = optional(list(number))<br/>    group_names            = optional(list(string), [])<br/>    home                   = optional(string)<br/>    home_mode              = optional(string)<br/>    shell                  = optional(string)<br/>    smb                    = optional(bool, false)<br/>    locked                 = optional(bool, false)<br/>    password_disabled      = optional(bool, false)<br/>    ssh_password_enabled   = optional(bool, false)<br/>    sshpubkey              = optional(string)<br/>    sudo_commands          = optional(list(string))<br/>    sudo_commands_nopasswd = optional(list(string))<br/>    webshare               = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_nfs_config"></a> [nfs\_config](#input\_nfs\_config) | Optional global NFS service configuration. | <pre>object({<br/>    protocols         = optional(list(string))<br/>    servers           = optional(number)<br/>    bindip            = optional(list(string))<br/>    allow_nonroot     = optional(bool)<br/>    userd_manage_gids = optional(bool)<br/>    v4_domain         = optional(string)<br/>    v4_krb            = optional(bool)<br/>    mountd_port       = optional(number)<br/>    rpclockd_port     = optional(number)<br/>    rpcstatd_port     = optional(number)<br/>    rdma              = optional(bool)<br/>  })</pre> | `null` | no |
| <a name="input_nfs_shares"></a> [nfs\_shares](#input\_nfs\_shares) | Map of logical NFS share names to their export configuration. | <pre>map(object({<br/>    path             = string<br/>    comment          = optional(string)<br/>    enabled          = optional(bool, true)<br/>    hosts            = optional(list(string))<br/>    networks         = optional(list(string))<br/>    ro               = optional(bool, false)<br/>    maproot_user     = optional(string)<br/>    maproot_group    = optional(string)<br/>    mapall_user      = optional(string)<br/>    mapall_group     = optional(string)<br/>    security         = optional(list(string))<br/>    expose_snapshots = optional(bool)<br/>  }))</pre> | `{}` | no |
| <a name="input_ntp_servers"></a> [ntp\_servers](#input\_ntp\_servers) | Map of NTP server hostnames or IPs to their configuration. | <pre>map(object({<br/>    iburst  = optional(bool, true)<br/>    burst   = optional(bool, false)<br/>    prefer  = optional(bool, false)<br/>    minpoll = optional(number, 6)<br/>    maxpoll = optional(number, 10)<br/>    force   = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_scrub_tasks"></a> [scrub\_tasks](#input\_scrub\_tasks) | Map of logical ZFS pool scrub task names to their configuration. | <pre>map(object({<br/>    pool_name   = string<br/>    description = optional(string)<br/>    threshold   = optional(number, 35)<br/>    enabled     = optional(bool, true)<br/>    schedule = optional(object({<br/>      minute = string<br/>      hour   = string<br/>      dom    = string<br/>      month  = string<br/>      dow    = string<br/>    }))<br/>  }))</pre> | `{}` | no |
| <a name="input_services"></a> [services](#input\_services) | Map of TrueNAS service names (e.g. "nfs", "cifs", "ssh") to their desired enabled/running state. | <pre>map(object({<br/>    enabled = optional(bool, true)<br/>    running = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_smb_config"></a> [smb\_config](#input\_smb\_config) | Optional global SMB service configuration. | <pre>object({<br/>    netbiosname      = optional(string)<br/>    workgroup        = optional(string)<br/>    description      = optional(string)<br/>    bindip           = optional(list(string))<br/>    aapl_extensions  = optional(bool)<br/>    multichannel     = optional(bool)<br/>    localmaster      = optional(bool)<br/>    minimum_protocol = optional(string)<br/>    encryption       = optional(string)<br/>    ntlmv1_auth      = optional(bool)<br/>    guest            = optional(string)<br/>    admin_group      = optional(string)<br/>    smb_options      = optional(string)<br/>  })</pre> | `null` | no |
| <a name="input_smb_shares"></a> [smb\_shares](#input\_smb\_shares) | Map of SMB share names to their configuration. | <pre>map(object({<br/>    path              = string<br/>    comment           = optional(string)<br/>    purpose           = optional(string)<br/>    enabled           = optional(bool, true)<br/>    browsable         = optional(bool, true)<br/>    ro                = optional(bool, false)<br/>    guestok           = optional(bool, false)<br/>    abe               = optional(bool)<br/>    acl               = optional(bool)<br/>    durablehandle     = optional(bool)<br/>    home              = optional(bool)<br/>    recyclebin        = optional(bool)<br/>    timemachine       = optional(bool)<br/>    timemachine_quota = optional(number)<br/>    hostsallow        = optional(list(string))<br/>    hostsdeny         = optional(list(string))<br/>  }))</pre> | `{}` | no |
| <a name="input_snapshot_tasks"></a> [snapshot\_tasks](#input\_snapshot\_tasks) | Map of logical periodic ZFS snapshot task names to their configuration. | <pre>map(object({<br/>    dataset        = string<br/>    recursive      = optional(bool, true)<br/>    exclude        = optional(list(string))<br/>    lifetime_value = number<br/>    lifetime_unit  = string<br/>    naming_schema  = optional(string, "auto-%Y-%m-%d_%H-%M")<br/>    allow_empty    = optional(bool, true)<br/>    enabled        = optional(bool, true)<br/>    schedule = object({<br/>      minute = string<br/>      hour   = string<br/>      dom    = string<br/>      month  = string<br/>      dow    = string<br/>      begin  = optional(string)<br/>      end    = optional(string)<br/>    })<br/>  }))</pre> | `{}` | no |
| <a name="input_ssh_config"></a> [ssh\_config](#input\_ssh\_config) | Optional SSH daemon configuration (leave null to keep TrueNAS defaults). | <pre>object({<br/>    tcpport               = optional(number, 22)<br/>    passwordauth          = optional(bool, false)<br/>    kerberosauth          = optional(bool, false)<br/>    tcpfwd                = optional(bool, false)<br/>    compression           = optional(bool, false)<br/>    bindiface             = optional(list(string))<br/>    password_login_groups = optional(list(string))<br/>    sftp_log_facility     = optional(string)<br/>    sftp_log_level        = optional(string)<br/>    options               = optional(string)<br/>  })</pre> | `null` | no |
| <a name="input_system_general"></a> [system\_general](#input\_system\_general) | Optional TrueNAS general system settings (timezone, Web UI ports/redirect, telemetry). | <pre>object({<br/>    timezone         = optional(string)<br/>    kbdmap           = optional(string)<br/>    ui_port          = optional(number)<br/>    ui_httpsport     = optional(number)<br/>    ui_httpsredirect = optional(bool)<br/>    ui_address       = optional(list(string))<br/>    ui_v6address     = optional(list(string))<br/>    ui_allowlist     = optional(list(string))<br/>    ui_consolemsg    = optional(bool)<br/>    usage_collection = optional(bool)<br/>  })</pre> | `null` | no |
| <a name="input_truenas_api_key"></a> [truenas\_api\_key](#input\_truenas\_api\_key) | TrueNAS API key (optional; defaults to TRUENAS\_API\_KEY env var). | `string` | `null` | no |
| <a name="input_truenas_ca_cert"></a> [truenas\_ca\_cert](#input\_truenas\_ca\_cert) | PEM-encoded CA certificate for verifying the TrueNAS TLS certificate (optional). | `string` | `null` | no |
| <a name="input_truenas_endpoint"></a> [truenas\_endpoint](#input\_truenas\_endpoint) | TrueNAS WebSocket API endpoint URL (optional; defaults to TRUENAS\_ENDPOINT env var, e.g. "wss://192.168.1.20/api/current"). | `string` | `null` | no |
| <a name="input_truenas_insecure"></a> [truenas\_insecure](#input\_truenas\_insecure) | Skip TLS certificate verification for self-signed TrueNAS certificates. | `bool` | `null` | no |
| <a name="input_truenas_username"></a> [truenas\_username](#input\_truenas\_username) | TrueNAS username associated with the API key for SCRAM-SHA-512 auth (optional; defaults to TRUENAS\_USERNAME env var). | `string` | `null` | no |
| <a name="input_zvols"></a> [zvols](#input\_zvols) | Map of full ZFS zvol names (e.g. "tank/block/vm-disk") to their configuration. | <pre>map(object({<br/>    volsize                 = number<br/>    volblocksize            = optional(number)<br/>    sparse                  = optional(bool, true)<br/>    comments                = optional(string)<br/>    compression             = optional(string)<br/>    sync                    = optional(string)<br/>    readonly                = optional(string)<br/>    copies                  = optional(number)<br/>    dedup                   = optional(string)<br/>    reservation             = optional(number)<br/>    refreservation          = optional(number)<br/>    snapdev                 = optional(string)<br/>    encryption              = optional(bool)<br/>    inherit_encryption      = optional(bool)<br/>    encryption_generate_key = optional(bool)<br/>    encryption_algorithm    = optional(string)<br/>    force_destroy           = optional(bool, false)<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_data_protection"></a> [data\_protection](#output\_data\_protection) | Configured periodic snapshot task IDs and pool scrub task IDs. |
| <a name="output_datasets"></a> [datasets](#output\_datasets) | Created ZFS dataset mountpoints and zvol IDs. |
| <a name="output_iam"></a> [iam](#output\_iam) | Created TrueNAS IAM groups, users, privileges, and API key IDs. |
| <a name="output_iam_api_key_values"></a> [iam\_api\_key\_values](#output\_iam\_api\_key\_values) | Sensitive API key secrets for created IAM keys (view with: tofu -chdir=stacks/bootstrap output -json iam\_api\_key\_values). |
| <a name="output_nfs_shares"></a> [nfs\_shares](#output\_nfs\_shares) | Configured NFS share IDs and exported paths. |
| <a name="output_smb_shares"></a> [smb\_shares](#output\_smb\_shares) | Configured SMB share IDs and backing paths. |
| <a name="output_system"></a> [system](#output\_system) | Configured NTP server IDs and managed TrueNAS service states. |
<!-- END_TF_DOCS -->
