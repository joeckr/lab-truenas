# data-protection

Manages scheduled TrueNAS data protection jobs: periodic ZFS snapshot tasks and ZFS pool scrub tasks.

## Usage

```hcl
module "data_protection" {
  source = "../../modules/data-protection"

  snapshot_tasks = {
    tank-daily = {
      dataset        = "tank"
      recursive      = true
      lifetime_value = 2
      lifetime_unit  = "WEEKS"
      schedule = {
        minute = "0"
        hour   = "0"
        dom    = "*"
        month  = "*"
        dow    = "*"
      }
    }
  }

  scrub_tasks = {
    tank-monthly = {
      pool_name   = "tank"
      description = "Monthly pool scrub"
      threshold   = 35
      schedule = {
        minute = "0"
        hour   = "3"
        dom    = "1"
        month  = "*"
        dow    = "*"
      }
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
| [truenas_periodic_snapshot_task.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/periodic_snapshot_task) | resource |
| [truenas_scrub_task.this](https://registry.terraform.io/providers/truenas/truenas/latest/docs/resources/scrub_task) | resource |
| [truenas_pool.scrub](https://registry.terraform.io/providers/truenas/truenas/latest/docs/data-sources/pool) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_scrub_tasks"></a> [scrub\_tasks](#input\_scrub\_tasks) | Map of logical ZFS pool scrub task names to their configuration. | <pre>map(object({<br/>    pool_name   = string<br/>    description = optional(string)<br/>    threshold   = optional(number, 35)<br/>    enabled     = optional(bool, true)<br/>    schedule = optional(object({<br/>      minute = string<br/>      hour   = string<br/>      dom    = string<br/>      month  = string<br/>      dow    = string<br/>    }))<br/>  }))</pre> | `{}` | no |
| <a name="input_snapshot_tasks"></a> [snapshot\_tasks](#input\_snapshot\_tasks) | Map of logical periodic ZFS snapshot task names to their configuration. | <pre>map(object({<br/>    dataset        = string<br/>    recursive      = optional(bool, true)<br/>    exclude        = optional(list(string))<br/>    lifetime_value = number<br/>    lifetime_unit  = string<br/>    naming_schema  = optional(string, "auto-%Y-%m-%d_%H-%M")<br/>    allow_empty    = optional(bool, true)<br/>    enabled        = optional(bool, true)<br/>    schedule = object({<br/>      minute = string<br/>      hour   = string<br/>      dom    = string<br/>      month  = string<br/>      dow    = string<br/>      begin  = optional(string)<br/>      end    = optional(string)<br/>    })<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_scrub_task_ids"></a> [scrub\_task\_ids](#output\_scrub\_task\_ids) | Map of logical scrub task names to their TrueNAS task IDs. |
| <a name="output_snapshot_task_ids"></a> [snapshot\_task\_ids](#output\_snapshot\_task\_ids) | Map of logical periodic snapshot task names to their TrueNAS task IDs. |
<!-- END_TF_DOCS -->
