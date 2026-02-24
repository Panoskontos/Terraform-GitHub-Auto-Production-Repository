variable "repository_name" {
  description = "Name of the GitHub repository"
  type        = string
}

variable "repository_description" {
  description = "Description of the GitHub repository"
  type        = string
}

variable "repository_visibility" {
  description = "Repository visibility: public or private"
  type        = string

  validation {
    condition     = contains(["public", "private"], var.repository_visibility)
    error_message = "repository_visibility must be \"public\" or \"private\"."
  }
}

variable "repository_auto_init" {
  description = "Create repository with initial commit and default branch"
  type        = bool
}

variable "readme_content" {
  description = "Content for the initial README.md"
  type        = string
}

variable "readme_commit_message" {
  description = "Commit message for the initial README"
  type        = string
}

variable "default_branch" {
  description = "Default branch name (e.g. main)"
  type        = string
}

variable "branches" {
  description = "Additional branch names to create from the default branch"
  type        = list(string)

  validation {
    condition     = length(var.branches) == 0 || alltrue([for b in var.branches : length(trimspace(b)) > 0])
    error_message = "Branch names must be non-empty strings."
  }
}

variable "file_path" {
  description = "Path to the file to create in the repository"
  type        = string
}

variable "required_approving_review_count" {
  description = "Number of required approving reviews before merging"
  type        = number
  default     = 1

  validation {
    condition     = var.required_approving_review_count >= 0 && var.required_approving_review_count <= 6
    error_message = "required_approving_review_count must be between 0 and 6."
  }
}

variable "require_code_owner_reviews" {
  description = "Require review from code owners"
  type        = bool
  default     = false
}

variable "enforce_admins" {
  description = "Enforce branch protection rules for admins"
  type        = bool
  default     = true
}

variable "enable_branch_protection" {
  description = "Enable branch protection on the default branch. Requires GitHub Pro for private repos (free tier only supports branch protection on public repos)."
  type        = bool
  default     = false
}
