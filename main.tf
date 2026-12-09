resource "azurerm_ip_group_cidr" "ip_group_cidrs" {
  for_each = var.ip_group_cidrs

  cidr        = each.value.cidr
  ip_group_id = each.value.ip_group_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

