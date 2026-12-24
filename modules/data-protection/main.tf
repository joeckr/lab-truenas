resource "truenas_periodic_snapshot_task" "this" {
  for_each = var.snapshot_tasks

  dataset        = each.value.dataset
  recursive      = each.value.recursive
  exclude        = each.value.exclude
  lifetime_value = each.value.lifetime_value
  lifetime_unit  = each.value.lifetime_unit
  naming_schema  = each.value.naming_schema
  allow_empty    = each.value.allow_empty
  enabled        = each.value.enabled
  schedule       = each.value.schedule
}

data "truenas_pool" "scrub" {
  for_each = toset([for v in var.scrub_tasks : v.pool_name])

  name = each.value
}

resource "truenas_scrub_task" "this" {
  for_each = var.scrub_tasks

  pool        = data.truenas_pool.scrub[each.value.pool_name].id
  description = each.value.description
  threshold   = each.value.threshold
  enabled     = each.value.enabled
  schedule    = each.value.schedule
}
