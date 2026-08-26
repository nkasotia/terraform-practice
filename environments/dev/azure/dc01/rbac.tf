module "key_vault_rbac" {
  source = "../../../../modules/azure/role-assignment"

  scope                = module.key_vault.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = module.managed_identity.principal_id
}