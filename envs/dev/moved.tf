moved {
  from = kubernetes_namespace_v1.checkout
  to   = module.checkout.kubernetes_namespace_v1.this
}

moved {
  from = kubernetes_resource_quota_v1.checkout
  to   = module.checkout.kubernetes_resource_quota_v1.this
}

moved {
  from = kubernetes_limit_range_v1.checkout
  to   = module.checkout.kubernetes_limit_range_v1.this
}
