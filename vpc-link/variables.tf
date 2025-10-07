variable "cloud_provider" {
  description = "cloud provider"
  type        = string
}
variable "app_name" {
  description = "application name"
  type        = string
}

variable "environment" {
  description = "environment"
  type        = string
}
variable "resource_suffix" {
  description = "resource suffix"
  type        = string
}
variable "correlative" {
  description = "correlative"
  type        = string
}
variable "security_group_id" {
    description = "The security group ID."
    type        = string
}
variable "subnet_private" {
    description = "The private subnet IDs."
    type        = list(string)
}
variable "enable_deletion_protection_nlb" {
    description = "If true, deletion of the load balancer will be disabled."
    type        = bool
    default     = false
}
variable "enable_cross_zone_load_balancing_nlb" {
  description = "If true, cross-zone load balancing of the load balancer will be enabled."
  type        = bool
  default     = false
}
variable "enforce_security_group_inbound_rules_on_private_link_traffic" {
    description = "If true, security group inbound rules will be enforced on private link traffic."
    type        = string
    default     = "off"
}
variable "vpc_id" {
  description = "The VPC ID."
  type        = string
}
variable "static_ips" {
    description = "A list of static IPs."
    type        = list(string)
}