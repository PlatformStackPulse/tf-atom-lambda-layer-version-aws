# -----------------------------------------------------------------------------
# tf-atom-lambda-layer-version-aws
#
# Single-resource atom: one aws_lambda_layer_version, gated by the standard
# `enabled` flag from context.tf. This resource has no tags.
# -----------------------------------------------------------------------------

resource "aws_lambda_layer_version" "this" {
  count = local.enabled ? 1 : 0

  layer_name = coalesce(var.layer_name, module.this.id)

  filename         = var.filename
  s3_bucket        = var.s3_bucket
  s3_key           = var.s3_key
  source_code_hash = var.source_code_hash

  compatible_runtimes      = var.compatible_runtimes
  compatible_architectures = var.compatible_architectures
  description              = var.description
  license_info             = var.license_info
}
