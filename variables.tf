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
  validation {
    condition = alltrue([
      for k, v in var.web_app_active_slots : (
        can(regex("^(/[^/]+/[^/]+)+$", v.slot_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

