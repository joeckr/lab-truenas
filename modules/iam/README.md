# iam

Manages TrueNAS SCALE local groups, users, RBAC privileges, and scoped API keys.

## Usage

```hcl
module "iam" {
  source = "../../modules/iam"

  groups = {
    media = {
      smb = true
    }
    csi-automation = {
      smb = false
    }
  }

  users = {
    csi = {
      full_name         = "Kubernetes CSI Automation"
      group_name        = "csi-automation"
      password_disabled = true
      shell             = "/usr/sbin/nologin"
    }
  }

  privileges = {
    csi-storage = {
      roles             = ["DATASET_WRITE", "SHARING_NFS_WRITE", "SNAPSHOT_WRITE"]
      local_group_names = ["csi-automation"]
    }
  }

  api_keys = {
    csi = {
      name     = "k8s-csi"
      username = "csi"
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
| [truenas_api_key.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/api_key) | resource |
| [truenas_group.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/group) | resource |
| [truenas_privilege.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/privilege) | resource |
| [truenas_user.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/user) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_api_keys"></a> [api\_keys](#input\_api\_keys) | Map of logical keys to TrueNAS API key configurations. | <pre>map(object({<br/>    name       = string<br/>    username   = string<br/>    expires_at = optional(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_groups"></a> [groups](#input\_groups) | Map of TrueNAS local group names to their configuration. | <pre>map(object({<br/>    gid                    = optional(number)<br/>    smb                    = optional(bool, false)<br/>    sudo_commands          = optional(list(string))<br/>    sudo_commands_nopasswd = optional(list(string))<br/>  }))</pre> | `{}` | no |
| <a name="input_privileges"></a> [privileges](#input\_privileges) | Map of custom TrueNAS RBAC privilege names to their configuration. | <pre>map(object({<br/>    roles             = list(string)<br/>    web_shell         = optional(bool, false)<br/>    local_groups      = optional(list(number))<br/>    local_group_names = optional(list(string), [])<br/>    ds_groups         = optional(list(number))<br/>  }))</pre> | `{}` | no |
| <a name="input_user_passwords"></a> [user\_passwords](#input\_user\_passwords) | Optional map of usernames to passwords (recommended: supply via TF\_VAR\_iam\_user\_passwords in ~/.mise/.env). | `map(string)` | `{}` | no |
| <a name="input_users"></a> [users](#input\_users) | Map of TrueNAS local usernames to their configuration. | <pre>map(object({<br/>    full_name              = string<br/>    uid                    = optional(number)<br/>    email                  = optional(string)<br/>    group                  = optional(number)<br/>    group_name             = optional(string)<br/>    group_create           = optional(bool, true)<br/>    groups                 = optional(list(number))<br/>    group_names            = optional(list(string), [])<br/>    home                   = optional(string)<br/>    home_mode              = optional(string)<br/>    shell                  = optional(string)<br/>    smb                    = optional(bool, false)<br/>    locked                 = optional(bool, false)<br/>    password_disabled      = optional(bool, false)<br/>    ssh_password_enabled   = optional(bool, false)<br/>    sshpubkey              = optional(string)<br/>    sudo_commands          = optional(list(string))<br/>    sudo_commands_nopasswd = optional(list(string))<br/>    webshare               = optional(bool, false)<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_api_key_ids"></a> [api\_key\_ids](#output\_api\_key\_ids) | Map of logical API key names to their TrueNAS API key IDs. |
| <a name="output_api_key_values"></a> [api\_key\_values](#output\_api\_key\_values) | Map of logical API key names to their secret key values. |
| <a name="output_group_ids"></a> [group\_ids](#output\_group\_ids) | Map of created group names to their TrueNAS group IDs. |
| <a name="output_privilege_ids"></a> [privilege\_ids](#output\_privilege\_ids) | Map of created privilege names to their TrueNAS privilege IDs. |
| <a name="output_user_ids"></a> [user\_ids](#output\_user\_ids) | Map of created usernames to their TrueNAS user IDs. |
<!-- END_TF_DOCS -->
