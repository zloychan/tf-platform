check "quotas_fit_the_cluster" {
  assert {
    condition = sum([
      module.checkout.quota_pods,
      module.catalog.quota_pods,
      module.payments.quota_pods
    ]) <= var.cluster_pod_capacity

    error_message = "Total team quotas exceed the pod capacity budget."
  }
}
