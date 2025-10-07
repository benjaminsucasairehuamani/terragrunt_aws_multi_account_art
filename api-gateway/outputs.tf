output "resource_name" {
  value = local.resource_name
  description = "The name of the resource."
}
output "api_gateway_arn" {
  value = aws_api_gateway_rest_api.example.execution_arn
    description = "The ARN of the API Gateway."
}
output "api_gateway_id" {
  value = aws_api_gateway_rest_api.example.id
  description = "The ID of the API Gateway."
}

output "api_gateway_stage_name" {
  value = aws_api_gateway_stage.example.stage_name
  description = "The name of the API Gateway stage."
}