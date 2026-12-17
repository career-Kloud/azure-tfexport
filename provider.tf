provider "azurerm" {
  features {
  }
  tenant_id                       = "3a49b3d0-1af1-41c3-adc3-537216118dd8"
  use_msi                         = true
  use_cli                         = true
  resource_provider_registrations = "none"
  subscription_id                 = "12e22f07-67e9-4d81-a339-79d25c1be491"
  environment                     = "public"
  client_id                       = "a1be0d7-6713-4b3c-b31a-c4b89870cfb7"
  client_secret                   = "1w88Q~IuFyWnWZmsERQ8dd9JwkpY1F4a5DxONcc6"
  use_oidc                        = false
}
