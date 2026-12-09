variable "web_app_active_slots" {
  description = <<EOT
Map of web_app_active_slots, attributes below
Required:
    - slot_id
Optional:
    - overwrite_network_config
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    slot_id                  = string
    overwrite_network_config = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

