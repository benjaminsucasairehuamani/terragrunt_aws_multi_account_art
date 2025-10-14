# Set account-wide variables. These are automatically pulled in to configure the remote state bucket in the root
# env.hcl configuration.
locals {
  account_name   = "pe-ibk-aws-cross-uat-01"
  aws_account_id = "664418951368" # TODO: replace me with your AWS account ID!
}