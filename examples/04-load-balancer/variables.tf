variable "plan" {
  description = "Load balancer plan code."
  type        = string
  default     = "lb-standard"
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
