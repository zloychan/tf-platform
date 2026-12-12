variable "environment" {
  description = "Target environment"
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod."
  }
}

variable "kube_context" {
  description = "Target Kubernetes context"
  type        = string
  default     = "kind-tf"
}

variable "checkout_quota" {
  description = "Resource quota for checkout"
  type = object({
    pods   = optional(number, 10)
    cpu    = optional(string, "2")
    memory = optional(string, "2Gi")
  })
  default = {}

  validation {
    condition     = var.checkout_quota.pods >= 1 && var.checkout_quota.pods <= 50
    error_message = "pods must be between 1 and 50."
  }
}
