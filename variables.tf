# -----------------------------------------------------------------------------
# Module-Specific Variables
#
# Note: Standard labeling variables (enabled, namespace, tenant, environment,
# stage, name, delimiter, attributes, tags, label_order, etc.) are provided
# by context.tf via the tf-label module.
# -----------------------------------------------------------------------------

variable "layer_name" {
  description = "Name of the Lambda layer. Defaults to the tf-label id (module.this.id) when null."
  type        = string
  default     = null
}

variable "filename" {
  description = "Path to the layer archive on the local filesystem. Conflicts with s3_bucket/s3_key."
  type        = string
  default     = null
}

variable "s3_bucket" {
  description = "S3 bucket containing the layer archive. Conflicts with filename."
  type        = string
  default     = null
}

variable "s3_key" {
  description = "S3 key of the layer archive. Conflicts with filename."
  type        = string
  default     = null
}

variable "source_code_hash" {
  description = "Base64-encoded SHA256 hash of the layer archive, used to trigger updates."
  type        = string
  default     = null
}

variable "compatible_runtimes" {
  description = "List of runtimes the layer is compatible with (e.g. [\"provided.al2023\"])."
  type        = list(string)
  default     = []
}

variable "compatible_architectures" {
  description = "List of instruction set architectures the layer is compatible with (x86_64, arm64)."
  type        = list(string)
  default     = null
}

variable "description" {
  description = "Description of the Lambda layer version."
  type        = string
  default     = null
}

variable "license_info" {
  description = "License info for the Lambda layer."
  type        = string
  default     = null
}
