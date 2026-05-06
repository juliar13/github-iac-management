variable "name" {
  description = "Repository name."
  type        = string
}

variable "description" {
  description = "Repository description."
  type        = string
  default     = null
}

variable "homepage_url" {
  description = "Repository homepage URL."
  type        = string
  default     = null
}

variable "visibility" {
  description = "Repository visibility."
  type        = string
  default     = "private"

  validation {
    condition     = contains(["private", "public", "internal"], var.visibility)
    error_message = "Repository visibility must be one of: private, public, internal."
  }
}

variable "topics" {
  description = "Repository topics."
  type        = list(string)
  default     = []
}

variable "auto_init" {
  description = "Create an initial commit with a README when creating a new repository."
  type        = bool
  default     = true
}

variable "gitignore_template" {
  description = "Name of the .gitignore template to use when creating a new repository."
  type        = string
  default     = null
}

variable "license_template" {
  description = "Name of the license template to use when creating a new repository."
  type        = string
  default     = null
}

variable "has_issues" {
  description = "Enable GitHub Issues."
  type        = bool
  default     = true
}

variable "has_projects" {
  description = "Enable GitHub Projects."
  type        = bool
  default     = true
}

variable "has_wiki" {
  description = "Enable the repository wiki."
  type        = bool
  default     = true
}

variable "has_discussions" {
  description = "Enable GitHub Discussions."
  type        = bool
  default     = false
}

variable "is_template" {
  description = "Mark the repository as a template repository."
  type        = bool
  default     = false
}

variable "archived" {
  description = "Archive the repository."
  type        = bool
  default     = false
}

variable "archive_on_destroy" {
  description = "Archive the repository instead of deleting it when Terraform destroys it."
  type        = bool
  default     = true
}

variable "allow_merge_commit" {
  description = "Allow merge commits."
  type        = bool
  default     = true
}

variable "allow_squash_merge" {
  description = "Allow squash merges."
  type        = bool
  default     = true
}

variable "allow_rebase_merge" {
  description = "Allow rebase merges."
  type        = bool
  default     = true
}

variable "allow_auto_merge" {
  description = "Allow auto-merge on pull requests."
  type        = bool
  default     = false
}

variable "delete_branch_on_merge" {
  description = "Automatically delete head branches after pull requests are merged."
  type        = bool
  default     = true
}

variable "vulnerability_alerts" {
  description = "Enable Dependabot vulnerability alerts."
  type        = bool
  default     = true
}
