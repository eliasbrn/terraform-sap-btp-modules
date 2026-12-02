output "role_collections" {
  description = "All Role Collections with their assigned roles"
  value = {
    for rc in data.btp_subaccount_role_collections.all.values :
    rc.name => rc.roles
  }
}
