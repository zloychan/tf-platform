resource "kubernetes_role_binding_v1" "view" {
  metadata {
    namespace = kubernetes_namespace_v1.this.metadata[0].name
    name      = "team-view"
  }

  subject {
    kind      = "Group"
    name      = "team-${var.team}"
    api_group = "rbac.authorization.k8s.io"
  }

  role_ref {
    kind      = "ClusterRole"
    name      = "view"
    api_group = "rbac.authorization.k8s.io"
  }
}

resource "kubernetes_service_account_v1" "deployer" {
  metadata {
    namespace = kubernetes_namespace_v1.this.metadata[0].name
    name      = "deployer"
  }
}

resource "kubernetes_role_v1" "deployer" {
  metadata {
    namespace = kubernetes_namespace_v1.this.metadata[0].name
    name      = "deployer"
  }

  rule {
    api_groups = ["apps"]
    resources  = ["deployments"]
    verbs      = ["get", "list", "watch", "create", "update", "patch", "delete"]
  }

  rule {
    api_groups = [""]
    resources  = ["configmaps", "services", "secrets"]
    verbs      = ["get", "list", "watch", "create", "update", "patch", "delete"]
  }

  rule {
    api_groups = [""]
    resources  = ["pods"]
    verbs      = ["get", "list", "watch"]
  }
}

resource "kubernetes_role_binding_v1" "deployer" {
  metadata {
    namespace = kubernetes_namespace_v1.this.metadata[0].name
    name      = "deployer"
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account_v1.deployer.metadata[0].name
    namespace = kubernetes_namespace_v1.this.metadata[0].name
  }

  role_ref {
    kind      = "Role"
    name      = kubernetes_role_v1.deployer.metadata[0].name
    api_group = "rbac.authorization.k8s.io"
  }
}
