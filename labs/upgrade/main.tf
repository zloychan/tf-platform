resource "kubernetes_namespace_v1" "tools" {
  metadata {
    name = "platform-tools"
    labels = {
      team = "platform"
    }
  }
}

resource "kubernetes_config_map_v1" "banner" {
  metadata {
    name      = "banner"
    namespace = kubernetes_namespace_v1.tools.metadata[0].name
  }
  data = {
    message = "Managed by the platform team"
  }
}
