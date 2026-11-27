terraform {
  backend "azurerm" {
    use_oidc             = true                                    # Can also be set via `ARM_USE_OIDC` environment variable.
    use_azuread_auth     = true                                    # Can also be set via `ARM_USE_AZUREAD` environment variable.
    tenant_id            = "098a0149-3362-4f77-8df0-5102424311ce"  # Can also be set via `ARM_TENANT_ID` environment variable.
    client_id            = "ac7481b0-2503-4d25-b475-51c0a40dd854"  # Can also be set via `ARM_CLIENT_ID` environment variable.
    storage_account_name = "tfbackendsgaccgfdgd"                              # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "tfcontainer"                               # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "prod.terraform.tfstate"                # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }
}
