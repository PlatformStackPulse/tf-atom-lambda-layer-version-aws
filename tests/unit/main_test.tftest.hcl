mock_provider "aws" {}

# Standard tf-label inputs shared by every run block below.
variables {
  namespace           = "eg"
  stage               = "test"
  name                = "thing"
  s3_bucket           = "example-bucket"
  s3_key              = "layers/example.zip"
  compatible_runtimes = ["provided.al2023"]
}

run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should report enabled = true when enabled is left at its default."
  }

  assert {
    condition     = length(aws_lambda_layer_version.this) == 1
    error_message = "Exactly one aws_lambda_layer_version should be planned when enabled."
  }

  assert {
    condition     = aws_lambda_layer_version.this[0].layer_name == "eg-test-thing"
    error_message = "Layer name should default to the tf-label id."
  }
}

run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "Module should report enabled = false when enabled = false is passed."
  }

  assert {
    condition     = length(aws_lambda_layer_version.this) == 0
    error_message = "No aws_lambda_layer_version should be planned when disabled."
  }

  assert {
    condition     = output.id == null && output.arn == null
    error_message = "id and arn outputs should be null when the module is disabled."
  }
}
