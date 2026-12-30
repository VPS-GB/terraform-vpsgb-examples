variable "server_id" {
  description = "An active server with no public address yet, for example VPSGB-VPS-7KQ2M9XA."
  type        = string
}

variable "hostname" {
  description = "Set this once the hostname's A record points at the address, for example mail.example.com."
  type        = string
  default     = null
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
