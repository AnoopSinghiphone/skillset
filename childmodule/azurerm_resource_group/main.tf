resource "azurerm_resource_group" "sk" {
    for_each = var.sk
    name = each.value.resource_group_name
    location = each.value.location
}