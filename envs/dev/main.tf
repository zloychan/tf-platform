resource "kubernetes_namespace_v1" "checkout" {
  metadata {
    name = "checkout-dev"
    labels = {
      team        = "checkout"
      environment = "dev"
      tier        = "web"
    }
  }
}

resource "kubernetes_resource_quota_v1" "checkout" {
  metadata {
    name      = "team-quota"
    namespace = kubernetes_namespace_v1.checkout.metadata[0].name
  }

  spec {
    hard = {
      pods              = "10"
      "requests.cpu"    = "2"
      "requests.memory" = "2Gi"
    }
  }
}

resource "kubernetes_limit_range_v1" "checkout" {
  metadata {
    name      = "team-limits"
    namespace = kubernetes_namespace_v1.checkout.metadata[0].name
  }

  spec {
    limit {
      type            = "Container"
      default         = { memory = "256Mi" }
      default_request = { cpu = "100m", memory = "128Mi" }
    }
  }
}

resource "kubernetes_config_map_v1" "checkout_contact" {
  metadata {
    name      = "team-contact"
    namespace = kubernetes_namespace_v1.checkout.metadata[0].name
  }
  data = {
    oncall = "#checkout-oncall"
  }
}
