resource "azurerm_resource_group" "my-rg" {
  name     = var.rg-name
  location = var.location-var
}

resource "azurerm_container_registry" "my-acr" {
  name                = var.acr-name
  resource_group_name = azurerm_resource_group.my-rg.name
  location            = azurerm_resource_group.my-rg.location
  sku                 = var.acr-sku

  admin_enabled = true
}

resource "azurerm_kubernetes_cluster" "my-aks" {
  name                = var.aks-name
  location            = azurerm_resource_group.my-rg.location
  resource_group_name = azurerm_resource_group.my-rg.name
  dns_prefix = var.aks-dns

  default_node_pool {
    name       = var.nodepool-name
    node_count = var.node-count
    vm_size    = var.node-vm-size
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
  }
}

resource "azurerm_role_assignment" "acr-aks" {
  principal_id                     = azurerm_kubernetes_cluster.my-aks.kubelet_identity[0].object_id
  role_definition_name             = "AcrPull"
  scope                            = azurerm_container_registry.my-acr.id
  skip_service_principal_aad_check = true
}