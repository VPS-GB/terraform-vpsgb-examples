variable "name" {
  description = "Prefix for everything this creates."
  type        = string
  default     = "demo"
}

variable "web_plan" {
  description = "Plan code for the web server."
  type        = string
  default     = "AB-2.2"
}

variable "db_plan" {
  description = "Plan code for the database server."
  type        = string
  default     = "AG-1.4"
}

variable "storage_plan" {
  description = "Object storage plan code."
  type        = string
  default     = "obj-50"
}

variable "image" {
  description = "Server image code. The lookups example lists them."
  type        = string
  default     = "debian-13"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key to install on the server."
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "admin_cidrs" {
  description = "IPv4 ranges allowed to reach SSH, HTTP and HTTPS on the web server, for example [\"192.0.2.0/24\"]."
  type        = list(string)
}

variable "on_destroy" {
  description = "\"error\" makes a destroy fail, so nothing paid ends by accident. \"cancel\" lets terraform destroy cancel it."
  type        = string
  default     = "error"

  validation {
    condition     = contains(["error", "cancel"], var.on_destroy)
    error_message = "Use \"error\" or \"cancel\"."
  }
}
