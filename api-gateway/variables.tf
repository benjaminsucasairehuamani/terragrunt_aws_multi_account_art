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
variable "create_iam_role_apig_account" {
    description = "Flag to decide whether to create the IAM role for the API Gateway account."
    type        = bool
    default     = false
}
variable "api_name" {
    description = "The name of the API."
    type        = string
}
variable "stage_name" {
    description = "The name of the stage."
    type        = string
}
variable "cache_cluster_enabled" {
    description = "Flag to decide whether to enable the cache cluster."
    type        = bool
    default     = false
}
variable "xray_tracing_enabled" {
    description = "Flag to decide whether to enable the X-Ray tracing."
    type        = bool
    default     = false
}
variable "retention_log_group" {
    description = "The number of days to retain log events."
    type        = number
    default     = 30
}
variable "vpc_endpoint_id" {
    description = "VPC Endpoint ID"
    type        = string
    default = "vpce-1a2b3c4d"
}
variable "aws_region" {
    description = "The AWS region."
    type        = string
    default     = "us-east-1"
}

variable "aws_account_id" {
    description = "The AWS account ID."
    type        = string
}
variable "stage_variables" {
    description = "Variables de etapa para API Gateway"
    type        = map(string)
    default     = {}
}
variable "logging_level" {
    type        = string
    description = "The logging level of the API. One of - OFF, INFO, ERROR"
    default     = "INFO"
    validation {
        condition     = contains(["OFF", "INFO", "ERROR"], var.logging_level)
        error_message = "Valid values for var: logging_level are (OFF, INFO, ERROR)."
    }
}
variable "metrics_enabled" {
    description = "A flag to indicate whether to enable metrics collection."
    type        = bool
    default     = false
}
variable "data_trace_enabled" {
    description = "Whether data trace logging is enabled for this method, which effects the log entries pushed to Amazon CloudWatch Logs."
    type        = bool
    default     = false
}