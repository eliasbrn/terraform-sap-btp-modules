variable "workplace_assignments_by_user" {
  description = "List of Users with their e-mail and SAP IdM workplace"
  type        = map(list(string))
}

variable "cf_org_id" {
  description = "ID of the Cloud Foundry Organization"
  type        = string
}

variable "cf_spaces" {
  description = "Lists all Cloud Foundry Space in the subaccount"
  type        = map(string)
}

variable "idp_user_origin" {
  description = "Identity Provider Origin used for all created platform users"
  type        = string
}

variable "directory_id" {
  description = "ID of the Directory"
  type        = string
  default     = null
}

variable "subaccount_id" {
  description = "ID of the Subaccount"
  type        = string
}

variable "subaccount_stage" {
  description = "Stage of the Subaccount"
  type        = string

  validation {
    condition = contains(
      ["SBX", "DEV", "QA", "INT", "PRD"],
      var.subaccount_stage
    )
    error_message = "subaccount_stage must be one of: SBX, DEV, QA, INT, PRD."
  }
}
