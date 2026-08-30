resource "azurerm_storage_container" "skcontainer" {
    for_each = var.skcontainer
    name = each.value.container_name
    storage_account_id = data.azurerm_storage_account.datastore[each.key].id
}
data "azurerm_storage_account" "datastore"{
    for_each = var.skcontainer
    name = each.value.storage_account_name
    resource_group_name = each.value.resource_group_name

    
}