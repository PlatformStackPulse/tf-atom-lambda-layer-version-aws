output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "The id (versioned ARN) of the Lambda layer version."
  value       = try(aws_lambda_layer_version.this[0].id, null)
}

output "arn" {
  description = "The ARN of the Lambda layer with version."
  value       = try(aws_lambda_layer_version.this[0].arn, null)
}

output "layer_arn" {
  description = "The ARN of the Lambda layer without version."
  value       = try(aws_lambda_layer_version.this[0].layer_arn, null)
}

output "version" {
  description = "The version number of the Lambda layer."
  value       = try(aws_lambda_layer_version.this[0].version, null)
}

output "source_code_size" {
  description = "Size in bytes of the Lambda layer archive."
  value       = try(aws_lambda_layer_version.this[0].source_code_size, null)
}
