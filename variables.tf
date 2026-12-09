variable "container_app_environment_certificate_lookup" {
  description = <<EOT
Map of container_app_environment_certificate_lookup, attributes below
Required:
    - container_app_environment_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    container_app_environment_id = string
    name                         = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

