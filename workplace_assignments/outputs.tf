output "users_with_workplaces" {
  description = "List of all Users with assigned SAP IdM Workplaces"
  value       = var.workplace_assignments_by_user
}

output "user_workplaces" {
  description = "List of all User to Workplace Assignments with their Email, Workplace and Permissions (Role Collections, CF Orgs, CF Spaces)"
  value       = local.user_workplaces
}

output "workplace_to_role_collection_assignments" {
  description = "List of all Role Collections with their assigned Users, grouped by Workplaces"
  value       = local.workplace_to_role_collection_assignments
}

output "cf_org_roles_by_user" {
  description = "List of all Users with their assigned Cloud Foundry Organization Roles"
  value       = local.cf_org_roles_by_user
}

output "cf_space_roles_by_space" {
  description = "List of all Users with their assigned Cloud Foundry Space Roles, grouped by Spaces"
  value       = local.cf_space_roles_by_space
}

# --------------------------------
# Trust Configuration
# --------------------------------
output "idp_app_origin" {
  description = "The Origin of the Identity Provider for Applications"
  value       = btp_subaccount_trust_configuration.this.origin
}

output "idp_user_origin" {
  description = "The Origin of the Identity Provider for Platform Users"
  value       = var.idp_user_origin
}
