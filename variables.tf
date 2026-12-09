variable "connect_vocabularies" {
  description = <<EOT
Map of connect_vocabularies, attributes below
Required:
    - content
    - instance_id
    - language_code
    - name
Optional:
    - region
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    content       = string
    instance_id   = string
    language_code = string
    name          = string
    region        = optional(string)
    tags          = optional(map(string))
    tags_all      = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

