module "repositories" {
  for_each = var.repositories

  source = "./modules/github-repository"

  name                   = coalesce(each.value.name, each.key)
  description            = each.value.description
  homepage_url           = each.value.homepage_url
  visibility             = each.value.visibility
  topics                 = each.value.topics
  auto_init              = each.value.auto_init
  gitignore_template     = each.value.gitignore_template
  license_template       = each.value.license_template
  has_issues             = each.value.has_issues
  has_projects           = each.value.has_projects
  has_wiki               = each.value.has_wiki
  has_discussions        = each.value.has_discussions
  is_template            = each.value.is_template
  archived               = each.value.archived
  archive_on_destroy     = each.value.archive_on_destroy
  allow_merge_commit     = each.value.allow_merge_commit
  allow_squash_merge     = each.value.allow_squash_merge
  allow_rebase_merge     = each.value.allow_rebase_merge
  allow_auto_merge       = each.value.allow_auto_merge
  delete_branch_on_merge = each.value.delete_branch_on_merge
  vulnerability_alerts   = each.value.vulnerability_alerts
}
