output "checkout_namespace" {
  description = "Namespace assigned to checkout"
  value       = kubernetes_namespace_v1.checkout.metadata[0].name
}
