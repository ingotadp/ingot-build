variable "project_id" {
  description = "The target Google Cloud project ID hosting IngotADP build artifacts."
  type        = string
}

variable "region" {
  description = "The default Google Cloud region."
  type        = string
  default     = "europe-west2"
}
