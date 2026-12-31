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
  validation {
    condition = alltrue([
      for k, v in var.container_app_environment_certificate_lookup : (
        (can(regex("^([a-z0-9])[a-z0-9-.]*[a-z0-9]$", v.name))) && (!can(regex("--", v.name)))
      )
    ])
    error_message = "all of: must consist of lower case alphanumeric characters or '-', start with an alphabetic character, and end with an alphanumeric character; must not contain '--'"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_app_environment_certificate_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.container_app_environment_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

