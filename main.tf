data "azurerm_key_vault_secret" "developer_app_insights_api_key" {
  for_each     = { for k, v in var.bot_channels_registrations : k => v if v.developer_app_insights_api_key_key_vault_id != null && v.developer_app_insights_api_key_key_vault_secret_name != null }
  name         = each.value.developer_app_insights_api_key_key_vault_secret_name
  key_vault_id = each.value.developer_app_insights_api_key_key_vault_id
}
resource "azurerm_bot_channels_registration" "bot_channels_registrations" {
  for_each = var.bot_channels_registrations

  location                                = each.value.location
  microsoft_app_id                        = each.value.microsoft_app_id
  microsoft_app_type                      = each.value.microsoft_app_type
  name                                    = each.value.name
  resource_group_name                     = each.value.resource_group_name
  sku                                     = each.value.sku
  cmk_key_vault_url                       = each.value.cmk_key_vault_url
  description                             = each.value.description
  developer_app_insights_api_key          = each.value.developer_app_insights_api_key != null ? each.value.developer_app_insights_api_key : try(data.azurerm_key_vault_secret.developer_app_insights_api_key[each.key].value, null)
  developer_app_insights_application_id   = each.value.developer_app_insights_application_id
  developer_app_insights_key              = each.value.developer_app_insights_key
  display_name                            = each.value.display_name
  endpoint                                = each.value.endpoint
  icon_url                                = each.value.icon_url
  microsoft_app_tenant_id                 = each.value.microsoft_app_tenant_id
  microsoft_app_user_assigned_identity_id = each.value.microsoft_app_user_assigned_identity_id
  public_network_access_enabled           = each.value.public_network_access_enabled
  streaming_endpoint_enabled              = each.value.streaming_endpoint_enabled
  tags                                    = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

