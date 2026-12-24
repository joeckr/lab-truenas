resource "truenas_dataset" "this" {
  for_each = var.datasets

  name                    = each.key
  comments                = each.value.comments
  compression             = each.value.compression
  atime                   = each.value.atime
  sync                    = each.value.sync
  recordsize              = each.value.recordsize
  quota                   = each.value.quota
  refquota                = each.value.refquota
  reservation             = each.value.reservation
  refreservation          = each.value.refreservation
  share_type              = each.value.share_type
  acltype                 = each.value.acltype
  aclmode                 = each.value.aclmode
  readonly                = each.value.readonly
  exec                    = each.value.exec
  snapdir                 = each.value.snapdir
  copies                  = each.value.copies
  dedup                   = each.value.dedup
  encryption              = each.value.encryption
  inherit_encryption      = each.value.inherit_encryption
  encryption_generate_key = each.value.encryption_generate_key
  encryption_algorithm    = each.value.encryption_algorithm
  force_destroy           = each.value.force_destroy
}

resource "truenas_zvol" "this" {
  for_each = var.zvols

  name                    = each.key
  volsize                 = each.value.volsize
  volblocksize            = each.value.volblocksize
  sparse                  = each.value.sparse
  comments                = each.value.comments
  compression             = each.value.compression
  sync                    = each.value.sync
  readonly                = each.value.readonly
  copies                  = each.value.copies
  dedup                   = each.value.dedup
  reservation             = each.value.reservation
  refreservation          = each.value.refreservation
  snapdev                 = each.value.snapdev
  encryption              = each.value.encryption
  inherit_encryption      = each.value.inherit_encryption
  encryption_generate_key = each.value.encryption_generate_key
  encryption_algorithm    = each.value.encryption_algorithm
  force_destroy           = each.value.force_destroy
}
