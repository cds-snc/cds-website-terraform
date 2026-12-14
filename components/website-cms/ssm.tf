resource "aws_ssm_parameter" "db_password" {
  name             = "/website/db_password"
  type             = "SecureString"
  value_wo         = var.rds_cluster_password
  value_wo_version = 1

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "github_token" {
  name             = "/website/github_token"
  type             = "SecureString"
  value_wo         = var.github_token
  value_wo_version = 1

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "admin_jwt_secret" {
  name             = "/website/admin_jwt_secret"
  type             = "SecureString"
  value_wo         = var.strapi_admin_jwt_secret
  value_wo_version = 1

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "api_token_salt" {
  name             = "/website/api_token_salt"
  type             = "SecureString"
  value_wo         = var.strapi_api_token_salt
  value_wo_version = 1

  lifecycle {
    prevent_destroy = true
  }
}

data "aws_ssm_parameter" "db_password" {
  name = "/website/db_password"
}