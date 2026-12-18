provider "azurerm" {
  features {
  }
  tenant_id                       = "*****"
  use_msi                         = true
  use_cli                         = true
  resource_provider_registrations = "none"
  subscription_id                 = "********"
  environment                     = "public"
  client_id                       = "*******"
  client_secret                   = "*******"
  use_oidc                        = false
}
