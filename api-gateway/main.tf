locals {
  resource_name = "${var.cloud_provider}-${var.environment}-ag-${var.app_name}-${var.resource_suffix}-${var.correlative}"
}
resource "aws_api_gateway_rest_api" "example" {
  body = jsonencode({
    openapi = "3.0.1"
    info = {
      title   = "example"
      version = "1.0"
    }
    paths = {
      "/examplepath" = {
        get = {
          responses = {
            "200" = {
              description = "200 response"
              content = {
                "application/json" = {
                  schema = {
                    ref = "#/components/schemas/Empty"
                  }
                }
              }
            }
          }
          x-amazon-apigateway-integration = {
            type = "mock"
            responses = {
              default = {
                statusCode = "200"
              }
            }
            requestTemplates = {
              "application/json" = "{\"statusCode\": 200}"
            }
            passthroughBehavior = "when_no_match"
          }
        }
      }
    }
  }
  )

  name = var.api_name
  description = "${var.cloud_provider}-ag-${var.app_name}-${var.resource_suffix}-${var.correlative}"
  lifecycle {
    create_before_destroy = true
  }
  endpoint_configuration {
    types = ["PRIVATE"]
  }
  tags = merge(
    {
      Name = local.resource_name
    }
  )
}

resource "aws_api_gateway_deployment" "example" {
  rest_api_id = aws_api_gateway_rest_api.example.id

  triggers = {
    redeployment = sha1(jsonencode(aws_api_gateway_rest_api.example.body))
    #policy_change = aws_api_gateway_rest_api_policy.test.policy
  }

  lifecycle {
    create_before_destroy = true
  }
  depends_on = [aws_api_gateway_rest_api_policy.test]
}

resource "aws_api_gateway_stage" "example" {
  deployment_id = aws_api_gateway_deployment.example.id
  rest_api_id   = aws_api_gateway_rest_api.example.id
  stage_name    = var.stage_name
  cache_cluster_enabled = var.cache_cluster_enabled
  xray_tracing_enabled  = var.xray_tracing_enabled
  access_log_settings {
    destination_arn = aws_cloudwatch_log_group.default.arn
    format          = jsonencode({
      requestId         = "$context.requestId",
      extendedRequestId = "$context.extendedRequestId",
      ip                = "$context.identity.sourceIp",
      caller            = "$context.identity.caller",
      user              = "$context.identity.user",
      requestTime       = "$context.requestTime",
      httpMethod        = "$context.httpMethod",
      resourcePath      = "$context.resourcePath",
      status            = "$context.status",
      protocol          = "$context.protocol",
      responseLength    = "$context.responseLength"
    })
  }
  depends_on = [aws_api_gateway_account.demo]
  lifecycle {
    ignore_changes = [deployment_id] ## Ignore changes aws_api_gateway_deployment
  }
  variables = var.stage_variables

}
resource "aws_api_gateway_method_settings" "example" {
  rest_api_id = aws_api_gateway_rest_api.example.id
  stage_name  = aws_api_gateway_stage.example.stage_name
  method_path = "*/*"

  settings {
    metrics_enabled = var.metrics_enabled
    logging_level   = var.logging_level
    data_trace_enabled = var.data_trace_enabled
  }
}
resource "aws_cloudwatch_log_group" "default" {

  name              = "/aws/apigateway/${local.resource_name}"
  retention_in_days = var.retention_log_group
  tags = merge(
    {
      Name ="/aws/apigateway/${local.resource_name}"
    }
  )
}



resource "aws_api_gateway_rest_api_policy" "test" {
  rest_api_id = aws_api_gateway_rest_api.example.id
  policy      = data.aws_iam_policy_document.Allow_VPCEndpoint_Origin.json
  lifecycle {
    # → Terraform ya no volverá a leer ni a escribir la política
    ignore_changes = [policy]
  }
}
data "aws_iam_policy_document" "Allow_VPCEndpoint_Origin" {
  statement {
    effect = "Allow"

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    actions   = ["execute-api:Invoke"]
    resources = ["arn:aws:execute-api:${var.aws_region}:${var.aws_account_id}:${aws_api_gateway_rest_api.example.id}/*"]
  }

  statement {
    effect = "Deny"

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    actions   = ["execute-api:Invoke"]
    resources = ["arn:aws:execute-api:${var.aws_region}:${var.aws_account_id}:${aws_api_gateway_rest_api.example.id}/*"]

    condition {
      test     = "StringNotEquals"
      variable = "aws:SourceVpce"
      values   = [var.vpc_endpoint_id]
    }
  }
}




resource "aws_iam_role" "cloudwatch" {
  count = var.create_iam_role_apig_account ? 1 : 0

  name               = "api_gateway_cloudwatch_global"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}

resource "aws_api_gateway_account" "demo" {
  cloudwatch_role_arn = var.create_iam_role_apig_account ? aws_iam_role.cloudwatch[0].arn : "arn:aws:iam::${var.aws_account_id}:role/api_gateway_cloudwatch_global"
}

data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["apigateway.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

data "aws_iam_policy_document" "cloudwatch" {
  statement {
    effect = "Allow"

    actions = [
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:DescribeLogGroups",
      "logs:DescribeLogStreams",
      "logs:PutLogEvents",
      "logs:GetLogEvents",
      "logs:FilterLogEvents",
    ]

    resources = ["*"]
  }
}

resource "aws_iam_role_policy" "cloudwatch" {
  count = var.create_iam_role_apig_account ? 1 : 0

  name   = "default"
  role   = aws_iam_role.cloudwatch[0].id
  policy = data.aws_iam_policy_document.cloudwatch.json
}

