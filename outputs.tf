output "repositories" {
  description = "Managed GitHub repositories."
  value = {
    for key, repository in module.repositories : key => {
      name           = repository.name
      full_name      = repository.full_name
      html_url       = repository.html_url
      ssh_clone_url  = repository.ssh_clone_url
      http_clone_url = repository.http_clone_url
    }
  }
}
