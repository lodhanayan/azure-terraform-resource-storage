# Azure Terraform Resource Storage

This repository provisions Azure resource groups and storage accounts using a parent-child module structure.

The root environment folders under `env/` call reusable modules from `modules/`:

- `modules/resource_group` creates one or more Azure resource groups.
- `modules/storage` creates one or more Azure storage accounts.
- `env/preprod` is the pre-production root module.
- `env/prod` is the production root module.

## Repository Layout

```text
.
├── modules
│   ├── resource_group
│   │   ├── main.tf
│   │   ├── output.tf
│   │   └── variable.tf
│   └── storage
│       ├── main.tf
│       └── variable.tf
└── env
    ├── preprod
    │   ├── main.tf
    │   ├── provider.tf
    │   └── variable.tf
    └── prod
        ├── main.tf
        ├── provider.tf
        └── variable.tf
```

## What This Deploys

### Resource Group Module

Creates Azure resource groups using `for_each` from the `rgs` input map.

### Storage Module

Creates Azure storage accounts using `for_each` from the `storage_accounts` input map.

The module supports these storage account properties:

- `name`
- `resource_group_name`
- `location`
- `account_tier`
- `account_replication_type`
- Optional:
  - `account_kind`
  - `access_tier`
  - `min_tls_version`
  - `allow_nested_items_to_be_public`
  - `tags`

## Environment Setup

Both `env/preprod` and `env/prod`:

- use the `hashicorp/azurerm` provider version `5.0.0`
- require Terraform `>= 1.14.0`
- use an Azure Blob Storage backend for remote state

The only backend difference between environments is the state file key:

- `preprod` uses `dev_terraform.tfstate`
- `prod` uses `prod_terraform.tfstate`

## Inputs

Each environment expects two variables:

- `rgs`
- `storage_accounts`

Example shape:

```hcl
rgs = {
  rg1 = {
    name     = "rg-example-preprod"
    location = "eastus"
  }
}

storage_accounts = {
  st1 = {
    name                     = "stexamplepreprod01"
    resource_group_name      = "rg-example-preprod"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    tags = {
      environment = "preprod"
    }
  }
}
```

## Outputs

The `resource_group` module exports:

- `resource_group_names`

This returns a map of resource group keys to their created names.

## Usage

Run Terraform from the environment directory you want to deploy.

### Preprod

```bash
cd env/preprod
terraform init
terraform plan
terraform apply
```

### Prod

```bash
cd env/prod
terraform init
terraform plan
terraform apply
```

## Notes

- Ensure the Azure backend storage account and container already exist before running `terraform init`.
- Make sure the values in `storage_accounts.resource_group_name` match the resource groups created in the same deployment.
- If you want to add more environments, copy one of the folders under `env/` and update the backend state key.
