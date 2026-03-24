variable "resource_group_name" {
  description = "First resource resource group I created using Azure"
  type        = string
  default     = "terraform-resource-group"
}

variable "location" {
  description = "Azure region central india"
  type        = string
  default     = "centralindia"
}
variable "vm_names" {
  description = "Names for virtual machines"
  type = list(string)
  default = ["web-server", "api-server", "db-server"]
}

variable "subnet_id" {
  description = "ID of the subnet to use for the virtual machines. If not provided, it will be fetched from the remote state of the networking module."
  type        = string
  default     = ""
}