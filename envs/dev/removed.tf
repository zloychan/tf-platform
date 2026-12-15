# Reporting has left. Its namespace stays in Kubernetes until the owner confirms deletion.
removed {
  from = module.reporting

  lifecycle {
    destroy = false
  }
}
