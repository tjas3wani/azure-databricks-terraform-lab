terraform {
  required_version = ">= 1.3"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
}
module "network" {
  source = "../../modules/network"

  resource_group_name = var.resource_group_name
  location            = var.location

  vnet_name           = "env-dev-vnet"
  vnet_address_space  = ["10.10.0.0/16"]

  public_subnet_cidr  = ["10.10.1.0/24"]
  private_subnet_cidr = ["10.10.2.0/24"]
}
module "databricks_workspace" {
  source = "../../modules/databricks-workspace"

  resource_group_name = var.resource_group_name
  location            = var.location

  workspace_name = "env-dev-workspace-01"

  vnet_id             = module.network.vnet_id
  private_subnet_name = "private-subnet"
  public_subnet_name  = "public-subnet"

  # Pass the association IDs here
  public_subnet_nsg_association_id  = module.network.public_subnet_nsg_association_id
  private_subnet_nsg_association_id = module.network.private_subnet_nsg_association_id


}

