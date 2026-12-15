
check "quotas_fit_the_cluster" {
  assert {
    condition = sum([for m in [module.checkout, module.catalog, module.search, module.reporting, module.payments] : m.quota_pods]) <= var.cluster_pod_capacity

    error_message = "Total team quotas exceed the pod capacity budget."
  }
}
