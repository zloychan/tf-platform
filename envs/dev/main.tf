module "checkout" {
  source = "../../modules/team-namespace"

  team        = "checkout"
  environment = var.environment
}
module "catalog" {
  source = "../../modules/team-namespace"

  team        = "catalog"
  environment = var.environment

  quota = {
    pods = 20
  }
}
