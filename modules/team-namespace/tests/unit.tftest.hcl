mock_provider "kubernetes" {}

variables {
  team        = "checkout"
  environment = "dev"
}

run "names_the_namespace_team_dash_environment" {
  command = plan

  assert {
    condition     = kubernetes_namespace_v1.this.metadata[0].name == "checkout-dev"
    error_message = "Expected namespace checkout-dev."
  }
}
run "quota_defaults_to_ten_pods" {
  command = plan

  assert {
    condition     = kubernetes_resource_quota_v1.this.spec[0].hard["pods"] == "10"
    error_message = "Default pod quota must be 10."
  }
}

run "rejects_unknown_environment" {
  command = plan

  variables {
    environment = "staging"
  }

  expect_failures = [var.environment]
}
run "deployer_cannot_read_secrets" {
  command = plan

  assert {
    condition = alltrue([
      for rule in kubernetes_role_v1.deployer.rule :
      !contains(rule.resources, "secrets") &&
      !contains(rule.resources, "*")
    ])
    error_message = "The deployer role must not include secrets or wildcard resources."
  }
}
