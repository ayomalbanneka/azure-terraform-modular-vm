# Terraform Azure Infrastructure

A modular Terraform project for deploying and managing Azure cloud infrastructure including resource groups, virtual networks, storage accounts, and virtual machines.

## Project Overview

This project provisions a complete Azure infrastructure setup with the following components:

- **Resource Groups**: Logical containers for organizing Azure resources
- **Virtual Network (VNet)**: Networked environment for resources with configurable subnets
- **Virtual Machines**: Ubuntu-based VMs with public IP addresses and network interfaces

## Project Structure

```
.
├── networking/              # Virtual network and subnet configuration
│   ├── main.tf
│   ├── subnet.tf
│   ├── variable.tf
│   ├── vNet.tf
│   └── terraform.tfstate
├── resource_group/          # Azure Resource Group configuration
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   └── terraform.tfstate
├── virtual-machines/        # Virtual machine configuration
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── scripts/
│   │   └── nginx.sh         # VM provisioning script
│   └── terraform.tfstate
└── README.md
```

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.0
- [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli) installed and configured
- An active Azure subscription
- Azure credentials configured locally (`az login`)

## Configuration

### Key Variables

Each module uses the following common variables:

| Variable | Type | Default | Description |
|----------|------|---------|-------------|
| `resource_group_name` | string | `terraform-resource-group` | Name of the Azure resource group |
| `location` | string | `centralindia` | Azure region for resource deployment |
| `vm_names` | list(string) | `["web-server", "api-server", "db-server"]` | Names for virtual machines |
| `subnet_id` | string | (See variables.tf) | Subnet ID for VM deployment |

### Provider Configuration

The project uses the Azure Resource Manager (azurerm) provider:

```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.63.0"
    }
  }
}
```

## Usage

### Initialize Terraform

```bash
cd <module-directory>
terraform init
```

### Plan Deployment

```bash
terraform plan
```

Review the resources that will be created.

### Apply Configuration

```bash
terraform apply
```

Confirm the deployment by typing `yes` when prompted.

### Destroy Resources

```bash
terraform destroy
```

Confirm destruction by typing `yes` when prompted.

## Module Details

### Networking Module

Creates a virtual network with subnets for resource communication.

**Resources:**
- Azure Virtual Network (VNet)
- Subnets for VM deployment

**Outputs:**
- VNet ID
- Subnet ID

### Resource Group Module

Establishes a logical container for all resources.

**Resources:**
- Azure Resource Group

### Virtual Machines Module

Deploys Ubuntu VMs with network interfaces and public IPs.

**Resources:**
- Network Interfaces (NICs)
- Public IP Addresses
- Virtual Machines (Ubuntu 22.04 LTS, Standard_B2as_v2 SKU)
- Custom provisioning scripts (nginx.sh)

## State Management

Terraform state files are stored locally in each module directory. For production environments, consider configuring a remote backend:

```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-resource-group"
    storage_account_name = "tfstateaccount0328"
    container_name       = "tfstatecontainer"
    key                  = "terraform.tfstate"
  }
}
```

## Deployment Order

For proper resource dependencies, deploy modules in this order:

1. **Resource Group** - Create the resource container
2. **Networking** - Create VNet and subnets
3. **Virtual Machines** - Deploy compute resources

## Customization

### Modify Variables

Update `variables.tf` in each module or override at runtime:

```bash
terraform apply -var="location=eastus" -var="vm_names=[\"web-01\",\"web-02\"]"
```

### Create terraform.tfvars

```hcl
resource_group_name = "my-resource-group"
location            = "eastus"
vm_names            = ["frontend", "backend", "database"]
```

Then apply:

```bash
terraform apply -var-file="terraform.tfvars"
```

## Outputs

Each module exports useful information. View outputs with:

```bash
terraform output
```

Common outputs include:
- Resource Group ID
- VNet ID and subnet details
- Storage Account information
- Virtual Machine details (IDs, private/public IPs)

## Troubleshooting

### Authentication Issues

```bash
az login
az account set --subscription <subscription-id>
```

### State Conflicts

Remove local state and reinitialize:

```bash
rm terraform.tfstate terraform.tfstate.backup
terraform init
```

### Resource Already Exists

Check if resources exist in Azure. Either destroy them first or import into Terraform state:

```bash
terraform import azurerm_resource_group.az-rg /subscriptions/<sub-id>/resourceGroups/<rg-name>
```

## Best Practices

- Always run `terraform plan` before `terraform apply`
- Use `.tfvars` files for sensitive or environment-specific variables
- Keep state files secure and consider remote state storage
- Use version constraints for providers
- Document custom modifications to modules
- Use meaningful resource names for easier management

## Cost Estimation

Estimate costs before deployment:

```bash
terraform plan -out=tfplan
```

Review the resource types and counts. Estimated monthly costs depend on:
- VM size and running time
- Storage account usage
- Data transfer volumes

## Contributing

When modifying infrastructure:

1. Create a new branch
2. Update relevant module files
3. Run `terraform plan` to validate changes
4. Test thoroughly in a non-production environment
5. Document changes in commit messages

## License

This Terraform configuration is provided as-is for infrastructure management purposes.

## Support

For issues or questions:

- Check [Terraform Azure Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- Review Azure documentation for specific resources
- Verify Azure subscription limits and quotas
