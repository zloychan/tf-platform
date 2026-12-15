variable "team" {
  description = "Product team name"
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,20}$", var.team))
    error_message = "Use 2 to 21 lowercase letters, digits or dashes, starting with a letter."
  }
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod."
  }
}

variable "quota" {
  description = "Namespace resource budget"

  type = object({
    pods   = optional(number, 10)
    cpu    = optional(string, "2")
    memory = optional(string, "2Gi")
  })

  default = {}

  validation {
    condition     = var.quota.pods >= 1 && var.quota.pods <= 50
    error_message = "quota.pods must be between 1 and 50."
  }
}

variable "name_override" {
  description = "Only for namespaces that existed before this module. Leave unset for new teams."
  type        = string
  default     = null
}
variable "extra_viewers" {
  description = "Additional viewer groups keyed by a short name. The team key is reserved."
  type        = map(string)
  default     = {}
}
