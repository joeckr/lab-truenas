# shares-smb

Configures global TrueNAS SMB service settings and manages SMB shares.

## Usage

```hcl
module "shares_smb" {
  source = "../../modules/shares-smb"

  config = {
    workgroup       = "WORKGROUP"
    aapl_extensions = true
    ntlmv1_auth     = false
  }

  shares = {
    media = {
      path      = "/mnt/tank/media"
      comment   = "Shared media library"
      browsable = true
      guestok   = false
    }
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
| [truenas_smb_config.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/smb_config) | resource |
| [truenas_smb_share.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/smb_share) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_config"></a> [config](#input\_config) | Optional global SMB service configuration (leave null to keep TrueNAS defaults). | <pre>object({<br/>    netbiosname      = optional(string)<br/>    workgroup        = optional(string)<br/>    description      = optional(string)<br/>    bindip           = optional(list(string))<br/>    aapl_extensions  = optional(bool)<br/>    multichannel     = optional(bool)<br/>    localmaster      = optional(bool)<br/>    minimum_protocol = optional(string)<br/>    encryption       = optional(string)<br/>    ntlmv1_auth      = optional(bool)<br/>    guest            = optional(string)<br/>    admin_group      = optional(string)<br/>    smb_options      = optional(string)<br/>  })</pre> | `null` | no |
| <a name="input_shares"></a> [shares](#input\_shares) | Map of SMB share names to their configuration. | <pre>map(object({<br/>    path              = string<br/>    comment           = optional(string)<br/>    purpose           = optional(string)<br/>    enabled           = optional(bool, true)<br/>    browsable         = optional(bool, true)<br/>    ro                = optional(bool, false)<br/>    guestok           = optional(bool, false)<br/>    abe               = optional(bool)<br/>    acl               = optional(bool)<br/>    durablehandle     = optional(bool)<br/>    home              = optional(bool)<br/>    recyclebin        = optional(bool)<br/>    timemachine       = optional(bool)<br/>    timemachine_quota = optional(number)<br/>    hostsallow        = optional(list(string))<br/>    hostsdeny         = optional(list(string))<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_share_ids"></a> [share\_ids](#output\_share\_ids) | Map of SMB share names to their TrueNAS SMB share IDs. |
| <a name="output_share_paths"></a> [share\_paths](#output\_share\_paths) | Map of SMB share names to their backing filesystem paths. |
<!-- END_TF_DOCS -->
