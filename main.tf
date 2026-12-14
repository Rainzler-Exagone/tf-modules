resource "random_pet" "suffix" {
  length = 2
}

resource "local_file" "page" {
  for_each = toset(var.pages)
  filename = "${path.root}/out/${var.name}/${each.key}.html"
  content  = "<h1>${var.name}/${each.key} (${var.environment}) ${random_pet.suffix.id}</h1>\n"
}