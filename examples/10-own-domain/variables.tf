variable "domain" {
  description = "Your domain, for example shop.example.com."
  type        = string
}

variable "front_door_ipv4" {
  description = "The front door's IPv4 address, shown under \"Your own domains\" on the server's Networking page."
  type        = string
  default     = null
}

variable "verification_token" {
  description = "The token shown for the domain on the same page."
  type        = string
  default     = null
}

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

variable "on_destroy" {
  description = "\"error\" makes a destroy fail, so nothing paid ends by accident. \"cancel\" lets terraform destroy cancel it."
  type        = string
  default     = "error"

  validation {
    condition     = contains(["error", "cancel"], var.on_destroy)
    error_message = "Use \"error\" or \"cancel\"."
  }
}
