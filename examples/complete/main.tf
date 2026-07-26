# -----------------------------------------------------------------------------
# Complete example: tf-atom-lambda-layer-version-aws
# -----------------------------------------------------------------------------

provider "aws" {
  region = "eu-west-1"
}

module "lambda_layer" {
  source = "../../"

  namespace   = "eg"
  environment = "euw1"
  stage       = "app"
  name        = "shared-deps"

  s3_bucket           = "example-bucket"
  s3_key              = "layers/shared-deps.zip"
  compatible_runtimes = ["provided.al2023"]
  description         = "Shared dependencies layer"
}

output "layer_arn" {
  description = "Versioned ARN of the Lambda layer."
  value       = module.lambda_layer.arn
}
