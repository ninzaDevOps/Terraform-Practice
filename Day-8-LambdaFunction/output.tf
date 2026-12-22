output "lambda_function_name" {
  value = aws_lambda_function.example.function_name
}

output "lambda_function_arn" {
  value = aws_lambda_function.example.arn
}

output "s3_bucket_name" {
  value = aws_s3_bucket.example.bucket
}

output "eventbridge_rule_arn" {
  value = aws_cloudwatch_event_rule.s3_event.arn
}