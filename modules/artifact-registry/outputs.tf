output "repository_id" {
  description = "The identifier of the Docker Artifact Registry repository."
  value       = google_artifact_registry_repository.docker.repository_id
}

output "repository_url" {
  description = "The full registry URI used to push and pull container images."
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.docker.repository_id}"
}
