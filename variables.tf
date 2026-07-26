# -----------------------------------------------------------------------------
# Module-Specific Variables
#
# Note: Standard labeling variables (enabled, namespace, tenant, environment,
# stage, name, delimiter, attributes, tags, label_order, etc.) are provided
# by context.tf via the tf-label module.
# -----------------------------------------------------------------------------

variable "user_name" {
  description = "Name of the IAM user. Defaults to the tf-label id (module.this.id) when null."
  type        = string
  default     = null
}

variable "path" {
  description = "Path in which to create the IAM user."
  type        = string
  default     = "/"
}

variable "permissions_boundary" {
  description = "ARN of the policy that is used to set the permissions boundary for the user."
  type        = string
  default     = null
}

variable "force_destroy" {
  description = "When true, destroys the user even if it has non-Terraform-managed access keys, login profile, or MFA devices."
  type        = bool
  default     = false
}
