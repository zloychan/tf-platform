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
variable "cluster_pod_capacity" {
  description = "Pod capacity budget."
  type        = number
  default     = 110
}
