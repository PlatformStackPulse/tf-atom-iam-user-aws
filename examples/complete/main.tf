# -----------------------------------------------------------------------------
# Complete example: tf-atom-iam-user-aws
# -----------------------------------------------------------------------------

provider "aws" {
  region = "eu-west-1"
}

module "iam_user" {
  source = "../../"

  namespace   = "eg"
  environment = "euw1"
  stage       = "app"
  name        = "ci-deployer"

  path          = "/service/"
  force_destroy = true

  tags = {
    Team = "platform"
  }
}

output "user_arn" {
  description = "ARN of the IAM user."
  value       = module.iam_user.arn
}
