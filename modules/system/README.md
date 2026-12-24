# system

Configures core TrueNAS SCALE system settings: general settings (timezone, Web UI HTTPS redirect), NTP servers, core service states (`nfs`, `cifs`, `ssh`, etc.), and SSH daemon hardening.

## Usage

```hcl
module "system" {
  source = "../../modules/system"

  general = {
    timezone         = "America/New_York"
    ui_httpsredirect = true
    usage_collection = false
  }

  services = {
    nfs = {
      enabled = true
      running = true
    }
    cifs = {
      enabled = true
      running = true
    }
    ssh = {
      enabled = true
      running = true
    }
  }

  ssh_config = {
    passwordauth = false
  }
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6.0 |
| <a name="requirement_truenas"></a> [truenas](#requirement\_truenas) | >= 1.11.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_truenas"></a> [truenas](#provider\_truenas) | >= 1.11.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [truenas_ntp_server.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/ntp_server) | resource |
| [truenas_service.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/service) | resource |
| [truenas_ssh_config.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/ssh_config) | resource |
| [truenas_system_general.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/system_general) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_general"></a> [general](#input\_general) | Optional TrueNAS general system settings (timezone, Web UI ports/redirect, telemetry). Set to null to leave unmanaged. | <pre>object({<br/>    timezone         = optional(string)<br/>    kbdmap           = optional(string)<br/>    ui_port          = optional(number)<br/>    ui_httpsport     = optional(number)<br/>    ui_httpsredirect = optional(bool)<br/>    ui_address       = optional(list(string))<br/>    ui_v6address     = optional(list(string))<br/>    ui_allowlist     = optional(list(string))<br/>    ui_consolemsg    = optional(bool)<br/>    usage_collection = optional(bool)<br/>  })</pre> | `null` | no |
| <a name="input_ntp_servers"></a> [ntp\_servers](#input\_ntp\_servers) | Map of NTP server hostnames or IPs to their configuration. | <pre>map(object({<br/>    iburst  = optional(bool, true)<br/>    burst   = optional(bool, false)<br/>    prefer  = optional(bool, false)<br/>    minpoll = optional(number, 6)<br/>    maxpoll = optional(number, 10)<br/>    force   = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_services"></a> [services](#input\_services) | Map of TrueNAS service names (e.g. "nfs", "cifs", "ssh", "iscsitarget") to their desired enabled/running state. | <pre>map(object({<br/>    enabled = optional(bool, true)<br/>    running = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_ssh_config"></a> [ssh\_config](#input\_ssh\_config) | Optional SSH daemon configuration (leave null to keep TrueNAS defaults). | <pre>object({<br/>    tcpport               = optional(number, 22)<br/>    passwordauth          = optional(bool, false)<br/>    kerberosauth          = optional(bool, false)<br/>    tcpfwd                = optional(bool, false)<br/>    compression           = optional(bool, false)<br/>    bindiface             = optional(list(string))<br/>    password_login_groups = optional(list(string))<br/>    sftp_log_facility     = optional(string)<br/>    sftp_log_level        = optional(string)<br/>    options               = optional(string)<br/>  })</pre> | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_ntp_server_ids"></a> [ntp\_server\_ids](#output\_ntp\_server\_ids) | Map of configured NTP server addresses to their TrueNAS IDs. |
| <a name="output_services"></a> [services](#output\_services) | Map of managed TrueNAS services and their enabled/running state. |
<!-- END_TF_DOCS -->
