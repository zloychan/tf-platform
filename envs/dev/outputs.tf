output "checkout_namespace" {
  description = "Checkout namespace"
  value       = module.checkout.namespace
}
output "viewer_groups" {
  description = "Viewer groups returned by the team namespace modules."
  value       = flatten([for m in [module.checkout, module.catalog, module.search, module.reporting, module.payments] : m.viewer_groups])
}
