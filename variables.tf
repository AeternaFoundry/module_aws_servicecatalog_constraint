variable "servicecatalog_constraints" {
  description = <<EOT
Map of servicecatalog_constraints, attributes below
Required:
    - parameters
    - portfolio_id
    - product_id
    - type
Optional:
    - accept_language
    - description
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    parameters      = string
    portfolio_id    = string
    product_id      = string
    type            = string
    accept_language = optional(string)
    description     = optional(string)
    region          = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicecatalog_constraints : (
        v.accept_language == null || (contains(["en", "jp", "zh"], v.accept_language))
      )
    ])
    error_message = "must be one of: \"en\", \"jp\", \"zh\""
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

