output "web_app_active_slots_id" {
  description = "Map of id values across all web_app_active_slots, keyed the same as var.web_app_active_slots except keys with no id are omitted"
  value       = { for k, v in azurerm_web_app_active_slot.web_app_active_slots : k => v.id if v.id != null && length(v.id) > 0 }
}
output "web_app_active_slots_last_successful_swap" {
  description = "Map of last_successful_swap values across all web_app_active_slots, keyed the same as var.web_app_active_slots except keys with no last_successful_swap are omitted"
  value       = { for k, v in azurerm_web_app_active_slot.web_app_active_slots : k => v.last_successful_swap if v.last_successful_swap != null && length(v.last_successful_swap) > 0 }
}
output "web_app_active_slots_overwrite_network_config" {
  description = "Map of overwrite_network_config values across all web_app_active_slots, keyed the same as var.web_app_active_slots except keys with no overwrite_network_config are omitted"
  value       = { for k, v in azurerm_web_app_active_slot.web_app_active_slots : k => v.overwrite_network_config if v.overwrite_network_config != null }
}
output "web_app_active_slots_slot_id" {
  description = "Map of slot_id values across all web_app_active_slots, keyed the same as var.web_app_active_slots except keys with no slot_id are omitted"
  value       = { for k, v in azurerm_web_app_active_slot.web_app_active_slots : k => v.slot_id if v.slot_id != null && length(v.slot_id) > 0 }
}

