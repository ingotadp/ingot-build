output "repository_id" {
  description = "The identifier of the Docker Artifact Registry repository."
  value       = module.artifact_registry.repository_id
}

output "repository_url" {
  description = "The full registry URI used to push and pull container images."
  value       = module.artifact_registry.repository_url
}
