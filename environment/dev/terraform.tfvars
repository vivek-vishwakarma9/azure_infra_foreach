

rg_name = {
  rg1 = {
    name     = "vivek_rg212"
    location = "westus"
  }
}

st_name = {
  stg1 = {
    name                     = "stg232"
    rg_name                  = "vivek_rg212"
    location                 = "westus"
    account_replication_type = "GRS"
  }
}

vnet = {
  vnet1 = {
    name          = "frontend_vnet"
    location      = "westus"
    rg_name       = "vivek_rg212"
    address_space = ["10.0.0.0/16"]
  }

  vnet2 = {
    name          = "backend_vnet"
    location      = "westus"
    rg_name       = "vivek_rg212"
    address_space = ["10.1.0.0/16"]
  }
}



compute = {
  vm1 = {
    sub_name              = "frontend_sub"
    vnet_name             = "frontend_vnet"
    rg_name               = "vivek_rg212"
    pip_name              = "frontend_pip"
    nic_name              = "frontend_nic"
    location              = "westus"
    vm_name               = "vivek-frontend"
    size                  = "Standard_D2s_v3"
    publisher             = "Canonical"
    offer                 = "0001-com-ubuntu-server-focal"
    sku                   = "20_04-lts"
    version               = "latest"
    kv_rg_name             = "vivek_kv"
    kv_name               = "vivek-kv1"
    vm_username           = "username"
    vm_password           = "password"
    subnet_address_prefix = ["10.0.1.0/24"]
    custom_data_file = "scripts.sh" 

  }

  vm2 = {
    sub_name              = "backend_sub"
    vnet_name             = "backend_vnet"
    rg_name               = "vivek_rg212"
    pip_name              = "backend_pip"
    nic_name              = "backend_nic"
    location              = "westus"
    vm_name               = "vivek-backend"
    size                  = "Standard_D2s_v3"
    publisher             = "Canonical"
    offer                 = "0001-com-ubuntu-server-focal"
    sku                   = "20_04-lts"
    version               = "latest"
    kv_rg_name             = "vivek_kv"
    kv_name               = "vivek-kv1"
    vm_username           = "username"
    vm_password           = "password"
    subnet_address_prefix = ["10.1.2.0/24"]
    custom_data_file = "scripts.sh" 

  }
}

key_vault = {
  kv1 = {
    kv_name  = "vivek-kv4582555"
    rg_name  = "vivek_rg212"
    location = "eastus"
  }
}

pip = {
  pip1 = {
    pip_name = "frontend_pip"
    rg_name  = "vivek_rg212"
    location = "westus"
  }

  pip2 = {
    pip_name = "backend_pip"
    rg_name  = "vivek_rg212"
    location = "westus"
  }
}


sql_server = {
  server1 = {
    server_name = "vivek-srv5984"
    rg_name = "vivek_rg212"
    location = "centralindia"
    version_number = "12.0" 
    kv_name = "vivek-kv1"
    admin_username = "username"
    admin_password = "password"
    kv_rg_name = "vivek_kv"
  }
}

sql_database = {
  db1 = {
    sql_database_name = "vivek-dbcosmo"
    collation = "SQL_Latin1_General_CP1_CI_AS"
    license_type = "LicenseIncluded"
    max_size_gb = "2"
    sku_name = "S0"
    sql_server_name = "vivek-srv5984"
    rg_name = "vivek_rg212"
  }
}


nsg_rule = {
  rule1 = {
    nsg_name  = "vm1-nsg"
    location  = "westus"
    rg_name   = "vivek_rg212"
    sub_name  = "frontend_sub"
    vnet_name = "frontend_vnet"

    tags = {
      environment = "dev"
      owner       = "vivek"
    }

    security_rules = [
      {
        name                       = "Allow-SSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range           = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-HTTP"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range           = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
  

  rule2 = {
    nsg_name  = "vm1-nsg"
    location  = "westus"
    rg_name   = "vivek_rg212"
    sub_name  = "backend_sub"
    vnet_name = "backend_vnet"

    tags = {
      environment = "dev"
      owner       = "vivek"
    }

    security_rules = [
      {
        name                       = "Allow-SSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range           = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-HTTP"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range           = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}

