# Terraform GitHub Repository

Terraform module to create a production-ready GitHub repository with branch protection, multiple branches, and sensible defaults.

## Features

- Create a GitHub repository with configurable settings
- Initialize with README
- Create multiple branches from the default branch
- Branch protection rules (requires GitHub Pro for private repos)
  - Required pull request reviews
  - Dismiss stale reviews
  - Optional code owner reviews
  - Block force pushes and branch deletion

## Requirements

| Name | Version |
|------|---------|
| Terraform | >= 1.0 |
| GitHub Provider | ~> 6.0 |

## Prerequisites

1. [Terraform](https://developer.hashicorp.com/terraform/downloads) installed
2. GitHub personal access token with `repo` scope
3. Export your token:
   ```bash
   export GITHUB_TOKEN="your-token-here"
   ```

## Usage

1. Clone the repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/terra.git
   cd terra
   ```

2. Copy the example variables file:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

3. Edit `terraform.tfvars` with your values:
   ```hcl
   repository_name        = "my-new-repo"
   repository_description = "My production-ready repository"
   repository_visibility  = "private"
   ```

4. Initialize and apply:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

5. After initial creation, enable branch protection:
   ```hcl
   # In terraform.tfvars
   enable_branch_protection = true
   ```
   ```bash
   terraform apply
   ```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| repository_name | Name of the GitHub repository | `string` | n/a | yes |
| repository_description | Description of the GitHub repository | `string` | n/a | yes |
| repository_visibility | Repository visibility: public or private | `string` | n/a | yes |
| repository_auto_init | Create repository with initial commit | `bool` | n/a | yes |
| default_branch | Default branch name | `string` | n/a | yes |
| branches | Additional branch names to create | `list(string)` | n/a | yes |
| file_path | Path to the initial file | `string` | n/a | yes |
| readme_content | Content for the initial README | `string` | n/a | yes |
| readme_commit_message | Commit message for the initial README | `string` | n/a | yes |
| enable_branch_protection | Enable branch protection on default branch | `bool` | `false` | no |
| required_approving_review_count | Number of required approving reviews | `number` | `1` | no |
| require_code_owner_reviews | Require review from code owners | `bool` | `false` | no |
| enforce_admins | Enforce branch protection for admins | `bool` | `true` | no |

## Outputs

| Name | Description |
|------|-------------|
| repository_name | Name of the created repository |
| repository_full_name | Full name (owner/name) |
| repository_html_url | URL to the repository |
| repository_clone_url | HTTPS clone URL |
| repository_ssh_url | SSH clone URL |
| default_branch | Default branch name |
| branch_names | All branch names |

## Notes

- Branch protection requires GitHub Pro, Team, or Enterprise for private repositories
- Branch protection is disabled by default to allow initial setup
- Enable branch protection after the first `terraform apply`

## License

MIT License - see [LICENSE](LICENSE) for details.
