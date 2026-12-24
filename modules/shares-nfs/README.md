# shares-nfs

Configures global TrueNAS NFS service settings and manages NFS exports (for example, shared Proxmox VE ISO/template libraries or Kubernetes NFS volumes).

## Usage

```hcl
module "shares_nfs" {
  source = "../../modules/shares-nfs"

  config = {
    protocols = ["NFSV4"]
  }

  shares = {
    proxmox-iso = {
      path          = "/mnt/tank/proxmox/iso"
      comment       = "Proxmox VE ISOs, LXC templates, and snippets"
      networks      = ["192.168.1.0/24"]
      maproot_user  = "root"
      maproot_group = "wheel"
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
| [truenas_nfs_config.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/nfs_config) | resource |
| [truenas_nfs_share.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/nfs_share) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_config"></a> [config](#input\_config) | Optional global NFS service configuration (leave null to keep TrueNAS defaults). | <pre>object({<br/>    protocols         = optional(list(string))<br/>    servers           = optional(number)<br/>    bindip            = optional(list(string))<br/>    allow_nonroot     = optional(bool)<br/>    userd_manage_gids = optional(bool)<br/>    v4_domain         = optional(string)<br/>    v4_krb            = optional(bool)<br/>    mountd_port       = optional(number)<br/>    rpclockd_port     = optional(number)<br/>    rpcstatd_port     = optional(number)<br/>    rdma              = optional(bool)<br/>  })</pre> | `null` | no |
| <a name="input_shares"></a> [shares](#input\_shares) | Map of logical NFS share names to their export configuration. | <pre>map(object({<br/>    path             = string<br/>    comment          = optional(string)<br/>    enabled          = optional(bool, true)<br/>    hosts            = optional(list(string))<br/>    networks         = optional(list(string))<br/>    ro               = optional(bool, false)<br/>    maproot_user     = optional(string)<br/>    maproot_group    = optional(string)<br/>    mapall_user      = optional(string)<br/>    mapall_group     = optional(string)<br/>    security         = optional(list(string))<br/>    expose_snapshots = optional(bool)<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_share_ids"></a> [share\_ids](#output\_share\_ids) | Map of logical NFS share names to their TrueNAS NFS share IDs. |
| <a name="output_share_paths"></a> [share\_paths](#output\_share\_paths) | Map of logical NFS share names to their exported filesystem paths. |
<!-- END_TF_DOCS -->
