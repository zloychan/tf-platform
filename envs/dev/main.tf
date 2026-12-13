locals {
  team      = "checkout"
  namespace = "${local.team}-${var.environment}"

  labels = {
    team                           = local.team
    environment                    = var.environment
    "app.kubernetes.io/managed-by" = "terraform"
  }
}

resource "kubernetes_namespace_v1" "checkout" {
  metadata {
    name   = local.namespace
    labels = merge(local.labels, { tier = "web" })
  }
}

resource "kubernetes_resource_quota_v1" "checkout" {
  metadata {
    name      = "team-quota"
    namespace = kubernetes_namespace_v1.checkout.metadata[0].name
  }

  spec {
    hard = {
      pods              = tostring(var.checkout_quota.pods)
      "requests.cpu"    = var.checkout_quota.cpu
      "requests.memory" = var.checkout_quota.memory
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

# resource "kubernetes_config_map_v1" "checkout_contact" {
#   metadata {
#     name      = "team-contact"
#     namespace = kubernetes_namespace_v1.checkout.metadata[0].name
#   }
#   data = {
#     oncall = "#checkout-oncall"
#   }
# }
