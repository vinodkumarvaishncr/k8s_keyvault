module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  
  for_each    = var.resource_groups
  rg_name     = each.value.name
  rg_location = each.value.location
  rg_tags     = each.value.tags
   
}
 
 
#---------------------------------------------

module "key_vault" {
  source = "../../modules/azurerm_key_vault"
  depends_on = [module.resource_group]
  
  kvs = var.kvs
}

#---------------------------------------------

module "kv_secret" {
  depends_on = [module.key_vault]
  source     = "../../modules/azurerm_kv_secret"
  
  kv_secrets          = var.kv_secrets
  
}

 
#---------------------------------------------

module "k8s_cluster" {
  source = "../../modules/azurerm_k8s_services"
  depends_on = [module.resource_group]
     
  kubernetes_clusters = var.kubernetes_clusters

}
 