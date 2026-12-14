
include {
  path = find_in_parent_folders()
}

terraform {
  source = "../../components//website-cms"
}

inputs = {
  domain_name       = "strapi.cdssandbox.xyz"
  billing_tag_key   = "CostCentre"
  billing_tag_value = "WebsiteCMS"

  rds_cluster_password    = "MANAGED_IN_CONSOLE"
  strapi_admin_jwt_secret = "MANAGED_IN_CONSOLE"
  strapi_api_token_salt   = "MANAGED_IN_CONSOLE"
  github_token            = "MANAGED_IN_CONSOLE"
}
