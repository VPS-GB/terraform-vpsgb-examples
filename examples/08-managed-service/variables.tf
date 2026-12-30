variable "hosts" {
  description = "How many hosts to monitor."
  type        = number
  default     = 5
}

variable "telemetry" {
  description = "\"metrics\", or \"logs\" to add logs."
  type        = string
  default     = "metrics"
}

variable "company_name" {
  description = "Who the service is set up for."
  type        = string
}

variable "contact_name" {
  description = "The contact for the service."
  type        = string
}

variable "contact_email" {
  description = "Where activation and service email goes."
  type        = string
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
