variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-vm-demo"
}

variable "location" {
  description = "Azure region where resources will be created"
  type        = string
  default     = "East Asia"
}

variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "vm-demo"
}

variable "vm_size" {
  description = "Size of the virtual machine"
  type        = string
  default     = "Standard_B2s"
}

variable "os_type" {
  description = "Operating system type (Linux or Windows)"
  type        = string
  default     = "Linux"
  validation {
    condition     = contains(["Linux", "Windows"], var.os_type)
    error_message = "OS type must be either 'Linux' or 'Windows'."
  }
}

variable "admin_username" {
  description = "Administrator username for the VM"
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  description = "Administrator password for Windows VM (only used if os_type is Windows)"
  type        = string
  default     = null
  sensitive   = true
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key file (only used if os_type is Linux)"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "os_disk_type" {
  description = "Type of OS disk storage"
  type        = string
  default     = "Premium_LRS"
  validation {
    condition = contains([
      "Standard_LRS",
      "StandardSSD_LRS", 
      "Premium_LRS",
      "StandardSSD_ZRS",
      "Premium_ZRS"
    ], var.os_disk_type)
    error_message = "OS disk type must be one of: Standard_LRS, StandardSSD_LRS, Premium_LRS, StandardSSD_ZRS, Premium_ZRS."
  }
}

variable "create_public_ip" {
  description = "Whether to create a public IP address for the VM"
  type        = bool
  default     = true
}

variable "os_disk_size_gb" {
  description = "Size of the OS disk in GB"
  type        = number
  default     = 30
}

variable "data_disks" {
  description = "List of data disks to attach to the VM"
  type = list(object({
    name                 = string
    size_gb              = number
    storage_account_type = string
    caching              = string
  }))
  default = []
}