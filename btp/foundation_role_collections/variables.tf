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

variable "roles" {
  description = "List of all roles assigned to the subaccount"
  type = list(object({
    name                 = string
    role_template_name   = string
    app_id               = optional(string)
    role_template_app_id = optional(string)
  }))
}
