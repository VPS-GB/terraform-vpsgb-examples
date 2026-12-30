variable "plan" {
  description = "Server plan code. The lookups example lists them with prices."
  type        = string
  default     = "AB-1.2"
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
  description = "IPv4 ranges allowed to reach SSH, for example [\"192.0.2.0/24\"]."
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
