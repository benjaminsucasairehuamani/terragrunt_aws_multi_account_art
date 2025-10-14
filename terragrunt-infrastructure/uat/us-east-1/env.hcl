# Set common variables for the environment. This is automatically pulled in in the root terragrunt.hcl configuration to
# feed forward to the child modules.
locals {
  environment = "uat"
  i_gp = "ART_UAT_U072025-24_4866_092025"
}