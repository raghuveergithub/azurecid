# Reference existing Resource Group
 
data "azurerm_resource_group" "rg" {
 
  name = "1-e7701392-playground-sandbox"
 
}

# Virtual Network
 
resource "azurerm_virtual_network" "vnet" {
 
  name                = "demo-vnet"
 
  address_space       = ["10.0.0.0/16"]
 
  location            = data.azurerm_resource_group.rg.location
 
  resource_group_name = data.azurerm_resource_group.rg.name
 
}

# Subnet
 
resource "azurerm_subnet" "subnet" {
 
  name                 = "demo-subnet"
 
  resource_group_name  = data.azurerm_resource_group.rg.name
 
  virtual_network_name = azurerm_virtual_network.vnet.name
 
  address_prefixes     = ["10.0.1.0/24"]
 
}

resource "azurerm_subnet" "subnet2" {
 
  name                 = "demo-subnet-test"
 
  resource_group_name  = data.azurerm_resource_group.rg.name
 
  virtual_network_name = azurerm_virtual_network.vnet.name
 
  address_prefixes     = ["10.0.2.0/24"]
 
}
