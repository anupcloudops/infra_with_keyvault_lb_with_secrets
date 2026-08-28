rgs = {
  rg1 = {
    name     = "dev"
    location = "Central India"
  }
  rg2 = {
    name     = "prod"
    location = "east us"
  }
}
vnets = {
  spoke = {
    name          = "devvnet"
    location      = "central india"
    address_space = ["10.0.0.0/16"]
    rgname        = "dev"
  }
  hub = {
    name          = "prodvnet"
    location      = "central india"
    address_space = ["10.1.0.0/16"]
    rgname        = "prod"
  }
}
tubnets = {
  subnet1 = {
    name             = "vmsubnet"
    location         = "central india"
    vnet             = "devvnet"
    address_prefixes = ["10.0.1.0/24"]
    rgname           = "dev"
  }
  subnet2 = {
    name             = "AzureBastionSubnet"
    location         = "central india"
    vnet             = "prodvnet"
    address_prefixes = ["10.1.0.0/26"]
    rgname           = "prod"
  }
  subnet5 = {
    name             = "Azurelb"
    location         = "central india"
    vnet             = "prodvnet"
    address_prefixes = ["10.1.0.192/26"]
    rgname           = "prod"
  }
  subnet3 = {
    name             = "AzureFrewallSubnet"
    location         = "central india"
    vnet             = "prodvnet"
    address_prefixes = ["10.1.0.64/26"]
    rgname           = "prod"
  }
  subnet4 = {
    name             = "AzureApplicationGatewaySubnet"
    location         = "central india"
    vnet             = "prodvnet"
    address_prefixes = ["10.1.0.128/26"]
    rgname           = "prod"
  }
}
pips = {
  # bastion = {
  #   name              = "bastion"
  #   location          = "central india"
  #   rgname            = "prod"
  #   allocation_method = "Static"

  # }
  # appgw = {
  #   name              = "appgateway"
  #   location          = "central india"
  #   rgname            = "prod"
  #   allocation_method = "Static"

  # }
    lb = {
    name              = "lbp"
    location          = "central india"
    rgname            = "prod"
    allocation_method = "Static"

  }
  vm = {
    name              = "vm"
    location          = "central india"
    rgname            = "dev"
    allocation_method = "Static"
  }
}
nics = {
  vm1 = {
    name      = "vmnic"
    location  = "central india"
    rgname    = "dev"
    vnet      = "devvnet"
    subname   = "vmsubnet"
    pipname   = null
    icname    = "vmic"
   
  }
  vm2 = {
    name      = "vmnic2"
    location  = "central india"
    rgname    = "dev"
    vnet      = "devvnet"
    subname   = "vmsubnet"
    icname    = "vmic2"
    pipname   = "vm"
   
  }
}

nsgs = {
  nsg1 = {
    name     = "vmnsg"
    location = "central india"
    rgname   = "dev"

    rule = [
      {
        name                       = "ssh"
        priority                   = 200
        protocol                   = "Tcp"
        access                     = "Allow"
        direction                  = "Inbound"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "http"
        priority                   = 250
        protocol                   = "Tcp"
        access                     = "Allow"
        direction                  = "Inbound"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"

      }
    ]
  }
}
association = {
  ass1 = {
    rgname  = "dev"
    nsgname = "vmnsg"
    nicname = "vmnic"
  }
   ass2 = {
    rgname  = "dev"
    nsgname = "vmnsg"
    nicname = "vmnic2"
  }
}
vms = {
  vmt = {
    name                            = "testvm"
    location                        = "central India"
    size                            = "Standard_Dc1s_v3"
    nicname                         = "vmnic"
    rgname                          = "dev"


    disable_password_authentication = false
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    kvname = "anup-dev-kv-20260826"

    username_secret_name = "vm1-username"
    password_secret_name = "vm1-password"

    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  vmg = {
    name                            = "testvm2"
    location                        = "central India"
    size                            = "Standard_Dc1s_v3"
    nicname                         = "vmnic2"
    rgname                          = "dev"

    username_secret_name            = "vm2-username"
    password_secret_name            = "vm2-password"
    kvname = "anup-dev-kv-20260826"

    disable_password_authentication = false
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"

    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

bastion = {
  bastion1 = {
      name     = "tbastion"
    location = "central india"
    rgname   = "prod"
    vnet      = "prodvnet"
    subname   = "AzureBastionSubnet"
    pipname   = "bastion"
  }
}

appgw = {
  appgw = {
   name     = "tappgw"
    location = "central india"
    rgname   = "prod"
vnet      = "prodvnet"
    subname   = "AzureApplicationGatewaySubnet"
    pipname   = "appgateway"
  }
}
lb = {
  lb1 ={
    name     = "tlb"
    location = "central india"
    rgname   = "prod"
    vnet      = "prodvnet"
    subname   = "Azurelb"
    pipname   = "lbp"
  }
}

vnet_peering = {

  dev_to_prod = {
    name            = "dev-to-prod"
    vnetname        = "devvnet"
    rgname          = "dev"
    remote_vnetname = "prodvnet"
    remote_rgname   = "prod"
  }

  prod_to_dev = {
    name            = "prod-to-dev"
    vnetname        = "prodvnet"
    rgname          = "prod"
    remote_vnetname = "devvnet"
    remote_rgname   = "dev"
  }
}
keyvault = {
  kv1 = {
    name                        = "anup-dev-kv-20260826"
    location                    = "central india"
    resource_group_name         = "dev"
    enabled_for_disk_encryption = true
    soft_delete_retention_days  = 7
    purge_protection_enabled    = false
    sku_name                    = "standard"
  }
}

vm_credentials = {
  vm1 = {
    username = "actual-user"
    password = "Actual1-password"
    kvname = "anup-dev-kv-20260826"
    rgname = "dev"
  }

  vm2 = {
    username = "actual-user2"
    password = "Actual2-password2"
    kvname = "anup-dev-kv-20260826"
    rgname = "dev"
  }
}
