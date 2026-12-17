resource "azurerm_resource_group" "res-1" {
  location = "ukwest"
  name     = "careerkloud-intern"
  tags = {
    programme = "internship"
  }
}
resource "azurerm_ssh_public_key" "res-1" {
  location            = "francecentral"
  name                = "myvmterraform_key"
  public_key          = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDPDXavPPDYvnhQJROlIWqMCsJQRWwNyJyYoAxjx8JyScWrHOQs8whh4DWf9tScAd3+eQ57EOu9QZl04Zi8ZIYcsM1/DIreI7Xy+DEG9XlGgI7LeTp8Lv2ShosdJHQ/RuuwmZzX9xfYi7j6u1jcmu0w55/TmRdgBKKGyzCGvb+5oU5IXNsumjwEYYVRbJ+iK3Y9BkFxwpTWYwl9rsfAmM289DMWN1IrIy+9jJKMYs+zLEiuxpNoOeTD1UKMV9/xHoHCbKOJUwctL1RbX3jCTp/VGOFnbnY7hyvte5ZTvN7bCgQVXy03JuVSizCR4LXbMdfqyXPIdbJ/j7aOfljv8pnY87bLH71beHYhPCn5BXfGd+LFH/O7Xc0rCI4Yo6rZXaB5XNxg0QQWjx5pi0cuzQvmnKFgWfAYTpUenyJZX2jG6kJ1Wm+JpQCByjyDgngVhYWvElLbGd5RFYZ5l9LgG0AmtY7YJOC/+kAbKr3fKS6nlDA/onq/4nWy9oYZGKqNIhU= generated-by-azure"
  resource_group_name = azurerm_resource_group.res-1.name
}
resource "azurerm_linux_virtual_machine" "res-1" {
  admin_username        = "azureuser"
  location              = "francecentral"
  name                  = "myvmterraform"
  network_interface_ids = [azurerm_network_interface.res-1.id]
  os_managed_disk_id    = "/subscriptions/12e22f07-67e9-4d81-a339-79d25c1be491/resourceGroups/careerkloud-intern/providers/Microsoft.Compute/disks/myvmterraform_OsDisk_1_3a63aa953ab949aea4ee1f0065c10aeb"
  resource_group_name   = azurerm_resource_group.res-1.name
  secure_boot_enabled   = true
  size                  = "Standard_D2d_v4"
  vtpm_enabled          = true
  zone                  = "1"
  additional_capabilities {
  }
  admin_ssh_key {
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDPDXavPPDYvnhQJROlIWqMCsJQRWwNyJyYoAxjx8JyScWrHOQs8whh4DWf9tScAd3+eQ57EOu9QZl04Zi8ZIYcsM1/DIreI7Xy+DEG9XlGgI7LeTp8Lv2ShosdJHQ/RuuwmZzX9xfYi7j6u1jcmu0w55/TmRdgBKKGyzCGvb+5oU5IXNsumjwEYYVRbJ+iK3Y9BkFxwpTWYwl9rsfAmM289DMWN1IrIy+9jJKMYs+zLEiuxpNoOeTD1UKMV9/xHoHCbKOJUwctL1RbX3jCTp/VGOFnbnY7hyvte5ZTvN7bCgQVXy03JuVSizCR4LXbMdfqyXPIdbJ/j7aOfljv8pnY87bLH71beHYhPCn5BXfGd+LFH/O7Xc0rCI4Yo6rZXaB5XNxg0QQWjx5pi0cuzQvmnKFgWfAYTpUenyJZX2jG6kJ1Wm+JpQCByjyDgngVhYWvElLbGd5RFYZ5l9LgG0AmtY7YJOC/+kAbKr3fKS6nlDA/onq/4nWy9oYZGKqNIhU= generated-by-azure"
    username   = "azureuser"
  }
  boot_diagnostics {
  }
  identity {
    type = "SystemAssigned"
  }
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }
  source_image_reference {
    offer     = "ubuntu-24_04-lts"
    publisher = "canonical"
    sku       = "ubuntu-pro"
    version   = "latest"
  }
}
resource "azurerm_virtual_machine_extension" "res-1" {
  auto_upgrade_minor_version = true
  name                       = "AADSSHLoginForLinux"
  publisher                  = "Microsoft.Azure.ActiveDirectory"
  type                       = "AADSSHLoginForLinux"
  type_handler_version       = "1.0"
  virtual_machine_id         = azurerm_linux_virtual_machine.res-1.id
}
resource "azurerm_container_registry" "res-1" {
  location                      = "uksouth"
  name                          = "acrsybtestggpusnhesh5jsw"
  network_rule_bypass_option    = "None"
  public_network_access_enabled = false
  resource_group_name           = azurerm_resource_group.res-1.name
  sku                           = "Premium"
  tags = {
    environment = "staging"
    managedBy   = "Bicep"
    project     = "SYBTE"
  }
}
resource "azurerm_container_registry_scope_map" "res-1" {
  actions                 = ["repositories/*/metadata/read", "repositories/*/metadata/write", "repositories/*/content/read", "repositories/*/content/write", "repositories/*/content/delete"]
  container_registry_name = "acrsybtestggpusnhesh5jsw"
  description             = "Can perform all read, write and delete operations on the registry"
  name                    = "_repositories_admin"
  resource_group_name     = azurerm_resource_group.res-1.name
  depends_on = [
    azurerm_container_registry.res-1,
  ]
}
resource "azurerm_container_registry_scope_map" "res-2" {
  actions                 = ["repositories/*/content/read"]
  container_registry_name = "acrsybtestggpusnhesh5jsw"
  description             = "Can pull any repository of the registry"
  name                    = "_repositories_pull"
  resource_group_name     = azurerm_resource_group.res-1.name
  depends_on = [
    azurerm_container_registry.res-1,
  ]
}
resource "azurerm_container_registry_scope_map" "res-3" {
  actions                 = ["repositories/*/content/read", "repositories/*/metadata/read"]
  container_registry_name = "acrsybtestggpusnhesh5jsw"
  description             = "Can perform all read operations on the registry"
  name                    = "_repositories_pull_metadata_read"
  resource_group_name     = azurerm_resource_group.res-1.name
  depends_on = [
    azurerm_container_registry.res-1,
  ]
}
resource "azurerm_container_registry_scope_map" "res-4" {
  actions                 = ["repositories/*/content/read", "repositories/*/content/write"]
  container_registry_name = "acrsybtestggpusnhesh5jsw"
  description             = "Can push to any repository of the registry"
  name                    = "_repositories_push"
  resource_group_name     = azurerm_resource_group.res-1.name
  depends_on = [
    azurerm_container_registry.res-1,
  ]
}
resource "azurerm_container_registry_scope_map" "res-5" {
  actions                 = ["repositories/*/metadata/read", "repositories/*/metadata/write", "repositories/*/content/read", "repositories/*/content/write"]
  container_registry_name = "acrsybtestggpusnhesh5jsw"
  description             = "Can perform all read and write operations on the registry"
  name                    = "_repositories_push_metadata_write"
  resource_group_name     = azurerm_resource_group.res-1.name
  depends_on = [
    azurerm_container_registry.res-1,
  ]
}
resource "azurerm_dev_test_global_vm_shutdown_schedule" "res-1" {
  daily_recurrence_time = "1900"
  location              = "francecentral"
  timezone              = "Morocco Standard Time"
  virtual_machine_id    = azurerm_linux_virtual_machine.res-1.id
  notification_settings {
    email   = "tonychue@blacktechexpohotmail.onmicrosoft.com"
    enabled = true
  }
}
resource "azurerm_network_interface" "res-1" {
  location            = "francecentral"
  name                = "myvmterraform924"
  resource_group_name = azurerm_resource_group.res-1.name
  ip_configuration {
    name                          = "ipconfig1"
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.res-1.id
    subnet_id                     = azurerm_subnet.res-1.id
  }
}
resource "azurerm_network_interface_security_group_association" "res-1" {
  network_interface_id      = azurerm_network_interface.res-1.id
  network_security_group_id = azurerm_network_security_group.res-1.id
}
resource "azurerm_network_security_group" "res-1" {
  location            = "francecentral"
  name                = "myvmterraform-nsg"
  resource_group_name = azurerm_resource_group.res-1.name
}
resource "azurerm_network_security_rule" "res-1" {
  access                      = "Allow"
  destination_address_prefix  = "*"
  destination_port_range      = "22"
  direction                   = "Inbound"
  name                        = "SSH"
  network_security_group_name = "myvmterraform-nsg"
  priority                    = 300
  protocol                    = "Tcp"
  resource_group_name         = azurerm_resource_group.res-1.name
  source_address_prefix       = "*"
  source_port_range           = "*"
  depends_on = [
    azurerm_network_security_group.res-1,
  ]
}
resource "azurerm_network_security_group" "res-2" {
  location            = "uksouth"
  name                = "nsg-sybte-stg-apim-gpusnhesh5jsw"
  resource_group_name = azurerm_resource_group.res-1.name
  tags = {
    environment = "staging"
    managedBy   = "Bicep"
    project     = "SYBTE"
  }
}
resource "azurerm_network_security_rule" "res-2" {
  access                      = "Allow"
  destination_address_prefix  = "AzureKeyVault"
  destination_port_range      = "443"
  direction                   = "Outbound"
  name                        = "AllowAzureKeyVaultHttps"
  network_security_group_name = "nsg-sybte-stg-apim-gpusnhesh5jsw"
  priority                    = 100
  protocol                    = "Tcp"
  resource_group_name         = azurerm_resource_group.res-1.name
  source_address_prefix       = "VirtualNetwork"
  source_port_range           = "*"
  depends_on = [
    azurerm_network_security_group.res-2,
  ]
}
resource "azurerm_private_dns_zone" "res-1" {
  name                = "careerkloud.com"
  resource_group_name = azurerm_resource_group.res-1.name
}
resource "azurerm_private_dns_zone_virtual_network_link" "res-1" {
  name                 = "vnetintern"
  private_dns_zone_id  = azurerm_private_dns_zone.res-1.id
  registration_enabled = true
  virtual_network_id   = azurerm_virtual_network.res-2.id
}
resource "azurerm_private_endpoint" "res-1" {
  location            = "uksouth"
  name                = "pe-sybte-stg-acr-gpusnhesh5jsw"
  resource_group_name = azurerm_resource_group.res-1.name
  subnet_id           = azurerm_subnet.res-6.id
  tags = {
    environment = "staging"
    managedBy   = "Bicep"
    project     = "SYBTE"
  }
  private_service_connection {
    is_manual_connection           = false
    name                           = "sybte-stg-acr"
    private_connection_resource_id = azurerm_container_registry.res-1.id
    subresource_names              = ["registry"]
  }
}
resource "azurerm_public_ip" "res-1" {
  allocation_method   = "Static"
  location            = "francecentral"
  name                = "myvmterraform-ip"
  resource_group_name = azurerm_resource_group.res-1.name
  zones               = ["1"]
}
resource "azurerm_virtual_network" "res-1" {
  address_space       = ["172.16.0.0/16"]
  location            = "francecentral"
  name                = "vnet-francecentral-1"
  resource_group_name = azurerm_resource_group.res-1.name
}
resource "azurerm_subnet" "res-1" {
  address_prefixes     = ["172.16.0.0/24"]
  name                 = "snet-francecentral-1"
  resource_group_name  = azurerm_resource_group.res-1.name
  virtual_network_name = "vnet-francecentral-1"
  depends_on = [
    azurerm_virtual_network.res-1,
  ]
}
resource "azurerm_virtual_network" "res-2" {
  address_space       = ["10.10.0.0/16"]
  location            = "uksouth"
  name                = "vnet-sybte-stg-gpusnhesh5jsw"
  resource_group_name = azurerm_resource_group.res-1.name
  tags = {
    environment = "staging"
    managedBy   = "Bicep"
    project     = "SYBTE"
  }
}
resource "azurerm_subnet" "res-2" {
  address_prefixes     = ["10.10.0.0/24"]
  name                 = "snet-apim-integration"
  resource_group_name  = azurerm_resource_group.res-1.name
  virtual_network_name = "vnet-sybte-stg-gpusnhesh5jsw"
  delegation {
    name = "apim-standard-v2-integration"
    service_delegation {
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
      name    = "Microsoft.Web/serverFarms"
    }
  }
  depends_on = [
    azurerm_virtual_network.res-2,
  ]
}
resource "azurerm_subnet_network_security_group_association" "res-1" {
  network_security_group_id = azurerm_network_security_group.res-2.id
  subnet_id                 = azurerm_subnet.res-2.id
}
resource "azurerm_subnet" "res-3" {
  address_prefixes     = ["10.10.1.0/24"]
  name                 = "snet-backend-integration"
  resource_group_name  = azurerm_resource_group.res-1.name
  virtual_network_name = "vnet-sybte-stg-gpusnhesh5jsw"
  delegation {
    name = "app-service-integration"
    service_delegation {
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
      name    = "Microsoft.Web/serverFarms"
    }
  }
  depends_on = [
    azurerm_virtual_network.res-2,
  ]
}
resource "azurerm_subnet" "res-4" {
  address_prefixes     = ["10.10.2.0/24"]
  name                 = "snet-frontend-integration"
  resource_group_name  = azurerm_resource_group.res-1.name
  virtual_network_name = "vnet-sybte-stg-gpusnhesh5jsw"
  delegation {
    name = "app-service-integration"
    service_delegation {
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
      name    = "Microsoft.Web/serverFarms"
    }
  }
  depends_on = [
    azurerm_virtual_network.res-2,
  ]
}
resource "azurerm_subnet" "res-5" {
  address_prefixes     = ["10.10.3.0/24"]
  name                 = "snet-idea-engine-integration"
  resource_group_name  = azurerm_resource_group.res-1.name
  virtual_network_name = "vnet-sybte-stg-gpusnhesh5jsw"
  delegation {
    name = "app-service-integration"
    service_delegation {
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
      name    = "Microsoft.Web/serverFarms"
    }
  }
  depends_on = [
    azurerm_virtual_network.res-2,
  ]
}
resource "azurerm_subnet" "res-6" {
  address_prefixes                  = ["10.10.4.0/24"]
  name                              = "snet-private-endpoints"
  private_endpoint_network_policies = "Enabled"
  resource_group_name               = azurerm_resource_group.res-1.name
  virtual_network_name              = "vnet-sybte-stg-gpusnhesh5jsw"
  depends_on = [
    azurerm_virtual_network.res-2,
  ]
}
resource "azurerm_storage_account" "res-1" {
  account_replication_type = "LRS"
  account_tier             = "Premium"
  location                 = "ukwest"
  min_tls_version          = "TLS1_0"
  name                     = "storagerunuuo57tc2mg"
  resource_group_name      = azurerm_resource_group.res-1.name
}
resource "azurerm_service_plan" "res-1" {
  location            = "uksouth"
  name                = "asp-sybte-stg-backend-gpusnhesh5jsw"
  os_type             = "Linux"
  resource_group_name = azurerm_resource_group.res-1.name
  sku_name            = "P1v3"
  tags = {
    environment = "staging"
    managedBy   = "Bicep"
    project     = "SYBTE"
    workload    = "backend"
  }
}
resource "azurerm_service_plan" "res-2" {
  location            = "uksouth"
  name                = "asp-sybte-stg-frontend-gpusnhesh5jsw"
  os_type             = "Linux"
  resource_group_name = azurerm_resource_group.res-1.name
  sku_name            = "P1v3"
  tags = {
    environment = "staging"
    managedBy   = "Bicep"
    project     = "SYBTE"
    workload    = "frontend"
  }
}
resource "azurerm_service_plan" "res-3" {
  location            = "uksouth"
  name                = "asp-sybte-stg-idea-engine-gpusnhesh5jsw"
  os_type             = "Linux"
  resource_group_name = azurerm_resource_group.res-1.name
  sku_name            = "P1v3"
  tags = {
    environment = "staging"
    managedBy   = "Bicep"
    project     = "SYBTE"
    workload    = "idea-engine"
  }
}
