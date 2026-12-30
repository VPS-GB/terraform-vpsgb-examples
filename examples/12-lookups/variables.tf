variable "min_vcpu" {
  description = "The fewest vCPUs you need."
  type        = number
  default     = 2
}

variable "min_memory_mb" {
  description = "The least memory you need, in MB."
  type        = number
  default     = 4096
}
