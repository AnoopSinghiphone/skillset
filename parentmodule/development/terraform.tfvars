sks = {
    rg1 = {
        resource_group_name = "skresource"
        location = "eastus"
    }
}

skstorages = {
    sa1 = {
        storage_account_name = "skstorage"
        location = "eastus"
        resource_group_name = "skresource"
        account_tier = "Standard"
        account_replication_type = "LRS"
    }
}

skcontainers = {
    c1 = {
        container_name = "skcontainer"
        resource_group_name = "skresource"
        storage_account_name = "skstorage"
        
        
    }
}