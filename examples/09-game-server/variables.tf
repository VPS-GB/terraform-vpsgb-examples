variable "name" {
  description = "Your label for the server."
  type        = string
  default     = "Our world"
}

variable "title" {
  description = "Game code."
  type        = string
  default     = "beammp"
}

variable "plan" {
  description = "Game server plan code."
  type        = string
  default     = "gh-2"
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
