terraform {
  backend "azurerm" {
    resource_group_name  = "vinod-main-rg"
    storage_account_name = "vinodstoragetest22"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
    
  }
}