output "repository_name" {
  description = "Name of the GitHub repository"
  value       = github_repository.my_repository.name
}

output "repository_full_name" {
  description = "Full name of the repository (owner/name)"
  value       = github_repository.my_repository.full_name
}

output "repository_html_url" {
  description = "URL to the repository in the browser"
  value       = github_repository.my_repository.html_url
}

output "repository_clone_url" {
  description = "HTTPS clone URL"
  value       = github_repository.my_repository.http_clone_url
}

output "repository_ssh_url" {
  description = "SSH clone URL"
  value       = github_repository.my_repository.ssh_clone_url
}

output "default_branch" {
  description = "Default branch name"
  value       = var.default_branch
}

output "branch_names" {
  description = "All branch names (default + created branches)"
  value       = concat([var.default_branch], var.branches)
}
