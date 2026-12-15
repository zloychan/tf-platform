output "namespace" {
  description = "Created namespace name"
  value       = kubernetes_namespace_v1.this.metadata[0].name
}
output "deployer_service_account" {
  value = kubernetes_service_account_v1.deployer.metadata[0].name
}

output "viewer_groups" {
  value = values(local.viewers)
}

output "quota_pods" {
  description = "Pod quota allocated to the team."
  value       = var.quota.pods
}
