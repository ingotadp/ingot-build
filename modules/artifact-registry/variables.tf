variable "project_id" {
  description = "The Google Cloud project ID hosting the Artifact Registry repository."
  type        = string
}

variable "region" {
  description = "The Google Cloud region for the Docker Artifact Registry repository."
  type        = string
  default     = "europe-west2"
}

variable "repository_id" {
  description = "The identifier of the Artifact Registry Docker repository."
  type        = string
  default     = "ingot-artifacts"
}
