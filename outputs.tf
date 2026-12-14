output "site_id" {
  description = "Random identifier for this site."
  value       = random_pet.suffix.id
}

output "files" {
  description = "Map of page name to rendered file path."
  value       = { for k, f in local_file.page : k => f.filename }
}

output "page_count" {
  description = "Number of pages rendered."
  value       = length(var.pages)
}