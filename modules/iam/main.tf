resource "truenas_group" "this" {
  for_each = var.groups

  name                   = each.key
  gid                    = each.value.gid
  smb                    = each.value.smb
  sudo_commands          = each.value.sudo_commands
  sudo_commands_nopasswd = each.value.sudo_commands_nopasswd
}

resource "truenas_user" "this" {
  for_each = var.users

  username               = each.key
  full_name              = each.value.full_name
  uid                    = each.value.uid
  email                  = each.value.email
  group                  = each.value.group_name != null ? truenas_group.this[each.value.group_name].id : each.value.group
  group_create           = each.value.group_name != null ? false : each.value.group_create
  groups                 = length(each.value.group_names) > 0 || each.value.groups != null ? concat([for g in each.value.group_names : truenas_group.this[g].id], coalesce(each.value.groups, [])) : null
  home                   = each.value.home
  home_mode              = each.value.home_mode
  shell                  = each.value.shell
  smb                    = each.value.smb
  locked                 = each.value.locked
  password_disabled      = each.value.password_disabled
  password               = lookup(var.user_passwords, each.key, null)
  ssh_password_enabled   = each.value.ssh_password_enabled
  sshpubkey              = each.value.sshpubkey
  sudo_commands          = each.value.sudo_commands
  sudo_commands_nopasswd = each.value.sudo_commands_nopasswd
  webshare               = each.value.webshare
}

resource "truenas_privilege" "this" {
  for_each = var.privileges

  name         = each.key
  roles        = each.value.roles
  web_shell    = each.value.web_shell
  local_groups = length(each.value.local_group_names) > 0 || each.value.local_groups != null ? concat([for g in each.value.local_group_names : truenas_group.this[g].id], coalesce(each.value.local_groups, [])) : null
  ds_groups    = each.value.ds_groups
}

resource "truenas_api_key" "this" {
  for_each = var.api_keys

  name       = each.value.name
  username   = each.value.username
  expires_at = each.value.expires_at

  depends_on = [truenas_user.this]
}
