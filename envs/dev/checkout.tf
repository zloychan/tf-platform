resource "kubernetes_config_map_v1" "checkout_contact" {
  metadata {
    name      = "team-contact"
    namespace = kubernetes_namespace_v1.checkout.metadata[0].name
  }

  data = {
    oncall = "#checkout-oncall"
  }
}

ephemeral "random_password" "checkout_db" {
  length  = 24
  special = false
}

resource "kubernetes_secret_v1" "checkout_db" {
  metadata {
    name      = "checkout-db"
    namespace = kubernetes_namespace_v1.checkout.metadata[0].name
  }

  data_wo          = { password = ephemeral.random_password.checkout_db.result }
  data_wo_revision = 1
}
