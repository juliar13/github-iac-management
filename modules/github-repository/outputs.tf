output "name" {
  description = "Repository name."
  value       = github_repository.this.name
}

output "full_name" {
  description = "Repository full name."
  value       = github_repository.this.full_name
}

output "html_url" {
  description = "Repository HTML URL."
  value       = github_repository.this.html_url
}

output "ssh_clone_url" {
  description = "Repository SSH clone URL."
  value       = github_repository.this.ssh_clone_url
}

output "http_clone_url" {
  description = "Repository HTTPS clone URL."
  value       = github_repository.this.http_clone_url
}
