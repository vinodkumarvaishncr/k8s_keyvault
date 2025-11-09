# RG variables

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
    tags     = map(string)

  }))

}
########################################################
# key vault variables

variable "kvs" {
  type = map(object({
    name                            = string
    location                        = string
    resource_group_name             = string
    enabled_for_disk_encryption     = optional(bool) # true
    soft_delete_retention_days      = optional(number)
    purge_protection_enabled        = optional(bool)
    enabled_for_deployment          = optional(bool) # bool optional true
    enabled_for_template_deployment = optional(bool) # bool optional true
    rbac_authorization_enabled      = optional(bool) # optional bool false
    public_network_access_enabled   = optional(bool) # optional bool default true
    tags                            = optional(map(string))
    sku_name                        = string

    network_acls = optional(map(object({
      bypass                     = string
      default_action             = string
      ip_rules                   = optional(string)
      virtual_network_subnet_ids = optional(list(string))

    })))
  }))
}

########################################################

variable "kv_secrets" {
  type = map(object({
    key_vault_secret_name  = string
    key_vault_secret_value = string
    key_vault_name         = string
    resource_group_name    = string
  }))
}

 

########################
variable "kubernetes_clusters" {
  type = map(object({
    acr_name = string
    sku      = string

    aks_name                         = string
    location                         = string
    resource_group_name              = string
    dns_prefix                       = optional(string)
    tags                             = optional(map(string))
    role_definition_name             = string
    skip_service_principal_aad_check = bool
    default_node_pool = map(object({
      name       = string
      node_count = number
      vm_size    = string
    }))
    identity = optional(map(object({
      type = string
    })))
  }))
}

