variable "kubernetes_service_versions_lookup" {
  description = <<EOT
Map of kubernetes_service_versions_lookup, attributes below
Required:
    - location
Optional:
    - include_preview
    - version_prefix
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    location        = string
    include_preview = optional(bool)
    version_prefix  = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.kubernetes_service_versions_lookup : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

