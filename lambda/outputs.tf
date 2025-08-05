output "lambda_function_arn" {
  description = "ARN of the Lambda function."
  value       = module.lambda_function.lambda_function_arn
}

output "lambda_function_name" {
  description = "Name of the Lambda function."
  value       = module.lambda_function.lambda_function_name
}
