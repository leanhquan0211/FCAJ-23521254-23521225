resource "aws_apigatewayv2_api" "http_api" {
  name          = "${var.project_name}-http-api"
  protocol_type = "HTTP"

  # Khong cau hinh CORS: website va /api dung chung dia chi CloudFront nen trinh duyet khong can.
  # Nguon duoc phep goi do backend kiem tra qua ALLOWED_ORIGINS (lambda.tf).
}

resource "aws_apigatewayv2_stage" "default" {
  api_id      = aws_apigatewayv2_api.http_api.id
  name        = "$default"
  auto_deploy = true
}

resource "aws_apigatewayv2_integration" "lambda_integration" {
  api_id                 = aws_apigatewayv2_api.http_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = aws_lambda_function.backend.arn
  integration_method     = "POST"
  payload_format_version = "2.0"
}

locals {
  api_routes = [
    "POST /auth/register",
    "POST /auth/login",
    "GET /auth/session",
    "POST /auth/logout",
    "GET /me/registrations",
    "GET /health",
    "GET /events",
    "GET /events/{eventId}",
    "POST /events/{eventId}/registrations",
    "GET /registrations/{registrationId}",
    "POST /admin/login",
    "GET /admin/session",
    "POST /admin/logout",
    "GET /admin/events",
    "POST /admin/events",
    "PUT /admin/events/{eventId}",
    "DELETE /admin/events/{eventId}",
    "GET /admin/users",
    "PUT /admin/users/{userId}",
    "DELETE /admin/users/{userId}"
  ]
}

resource "aws_apigatewayv2_route" "routes" {
  for_each  = toset(local.api_routes)
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = each.value
  target    = "integrations/${aws_apigatewayv2_integration.lambda_integration.id}"
}

resource "aws_lambda_permission" "api_gateway" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.backend.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.http_api.execution_arn}/*/*"
}

