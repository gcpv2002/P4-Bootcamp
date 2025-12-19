# Resource group vars
variable "rg-name" {
  type = string
  default = "projectResources"
}

variable "location-var" {
  type = string
  default = "canadacentral"
}

# ACR vars
variable "acr-name" {
  type = string
  default = "bootcamp4"
}

variable "acr-sku" {
  type = string
  default = "Standard"
}

# AKS vars
variable "aks-name" {
  type = string
  default = "mycluster"
}

variable "aks-dns" {
  type = string
  default = "mycluster"
}

variable "nodepool-name" {
  type = string
  default = "agentpool"
}

variable "node-count" {
  type = number
  default = 1
}

variable "max-count" {
  type = number
  default = 1
}

variable "node-vm-size" {
  type = string
  default = "Standard_D4as_v5"
}