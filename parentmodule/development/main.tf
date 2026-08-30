module "resourcegroup" {
    source = "../../childmodule/azurerm_resource_group"
    sk = var.sks
}
module "storageaccount" {
    depends_on = [module.resourcegroup]
    source = "../../childmodule/azurerm_storage_account"
    skstorage = var.skstorages
}

module "container" {
    depends_on = [module.storageaccount]
    source = "../../childmodule/azurerm_storage_container"
    skcontainer = var.skcontainers
}