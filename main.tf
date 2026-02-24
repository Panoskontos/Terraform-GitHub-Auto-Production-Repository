provider "github" {}

resource "github_repository" "my_repository" {
  name        = var.repository_name
  description = var.repository_description
  visibility  = var.repository_visibility
  auto_init   = var.repository_auto_init
}

resource "github_repository_file" "readme" {
  repository          = github_repository.my_repository.name
  branch              = var.default_branch
  file                = var.file_path
  content             = var.readme_content
  commit_message      = var.readme_commit_message
  overwrite_on_create = true
}

resource "github_branch" "branch" {
  for_each      = toset(var.branches)
  repository    = github_repository.my_repository.name
  branch        = each.value
  source_branch = var.default_branch
}

resource "github_branch_protection" "default" {
  count = var.enable_branch_protection ? 1 : 0

  repository_id = github_repository.my_repository.node_id
  pattern       = var.default_branch

  required_pull_request_reviews {
    required_approving_review_count = var.required_approving_review_count
    dismiss_stale_reviews           = true
    require_code_owner_reviews      = var.require_code_owner_reviews
  }

  enforce_admins = var.enforce_admins

  allows_deletions    = false
  allows_force_pushes = false

  depends_on = [
    github_repository_file.readme,
    github_branch.branch
  ]
}