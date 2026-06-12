data "azurerm_subnet" "subnet_data" {
    for_each = var.nsg_rules
  name                 = each.value.sub_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}