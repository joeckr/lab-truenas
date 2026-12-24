# datasets

Creates and manages ZFS datasets and zvols on existing TrueNAS SCALE storage pools.

## Usage

```hcl
module "datasets" {
  source = "../../modules/datasets"

  datasets = {
    "tank/proxmox" = {
      comments    = "Proxmox VE shared storage root"
      compression = "LZ4"
      atime       = "OFF"
    }
    "tank/proxmox/iso" = {
      comments    = "Proxmox VE ISOs, LXC templates, and snippets"
      compression = "LZ4"
      atime       = "OFF"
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
| [truenas_dataset.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/dataset) | resource |
| [truenas_zvol.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/zvol) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_datasets"></a> [datasets](#input\_datasets) | Map of full ZFS dataset names (e.g. "tank/proxmox/iso") to their configuration. | <pre>map(object({<br/>    comments                = optional(string)<br/>    compression             = optional(string)<br/>    atime                   = optional(string)<br/>    sync                    = optional(string)<br/>    recordsize              = optional(string)<br/>    quota                   = optional(number)<br/>    refquota                = optional(number)<br/>    reservation             = optional(number)<br/>    refreservation          = optional(number)<br/>    share_type              = optional(string)<br/>    acltype                 = optional(string)<br/>    aclmode                 = optional(string)<br/>    readonly                = optional(string)<br/>    exec                    = optional(string)<br/>    snapdir                 = optional(string)<br/>    copies                  = optional(number)<br/>    dedup                   = optional(string)<br/>    encryption              = optional(bool)<br/>    inherit_encryption      = optional(bool)<br/>    encryption_generate_key = optional(bool)<br/>    encryption_algorithm    = optional(string)<br/>    force_destroy           = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_zvols"></a> [zvols](#input\_zvols) | Map of full ZFS zvol names (e.g. "tank/block/vm-disk") to their configuration. | <pre>map(object({<br/>    volsize                 = number<br/>    volblocksize            = optional(number)<br/>    sparse                  = optional(bool, true)<br/>    comments                = optional(string)<br/>    compression             = optional(string)<br/>    sync                    = optional(string)<br/>    readonly                = optional(string)<br/>    copies                  = optional(number)<br/>    dedup                   = optional(string)<br/>    reservation             = optional(number)<br/>    refreservation          = optional(number)<br/>    snapdev                 = optional(string)<br/>    encryption              = optional(bool)<br/>    inherit_encryption      = optional(bool)<br/>    encryption_generate_key = optional(bool)<br/>    encryption_algorithm    = optional(string)<br/>    force_destroy           = optional(bool, false)<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_dataset_ids"></a> [dataset\_ids](#output\_dataset\_ids) | Map of dataset names to their TrueNAS dataset IDs. |
| <a name="output_dataset_mountpoints"></a> [dataset\_mountpoints](#output\_dataset\_mountpoints) | Map of dataset names to their filesystem mountpoints (e.g. "/mnt/tank/proxmox/iso"). |
| <a name="output_zvol_ids"></a> [zvol\_ids](#output\_zvol\_ids) | Map of zvol names to their TrueNAS zvol IDs. |
<!-- END_TF_DOCS -->
