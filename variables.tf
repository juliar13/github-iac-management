variable "github_owner" {
  description = "GitHub user or organization that owns the repositories."
  type        = string
}

variable "repositories" {
  description = "GitHub repositories to manage. Map keys are used as repository names unless name is set."
  type = map(object({
    name                   = optional(string)
    description            = optional(string)
    homepage_url           = optional(string)
    visibility             = optional(string, "private")
    topics                 = optional(list(string), [])
    auto_init              = optional(bool, true)
    gitignore_template     = optional(string)
    license_template       = optional(string)
    has_issues             = optional(bool, true)
    has_projects           = optional(bool, true)
    has_wiki               = optional(bool, true)
    has_discussions        = optional(bool, false)
    is_template            = optional(bool, false)
    archived               = optional(bool, false)
    archive_on_destroy     = optional(bool, true)
    allow_merge_commit     = optional(bool, true)
    allow_squash_merge     = optional(bool, true)
    allow_rebase_merge     = optional(bool, true)
    allow_auto_merge       = optional(bool, false)
    delete_branch_on_merge = optional(bool, true)
    vulnerability_alerts   = optional(bool, true)
  }))
  default = {}

  validation {
    condition = alltrue([
      for repository in var.repositories : contains(["private", "public", "internal"], repository.visibility)
    ])
    error_message = "Repository visibility must be one of: private, public, internal."
  }
}
