variable "central_audit_bucket" {
  description = "S3 bucket for centralizing logs."
  type        = string
  default     = "null"
}

variable "account_id" {
  description = "AWS account ID to configure aws config recorder for"
  type        = string
}

variable "is_enabled" {
  description = "Flag to enable or disable the configuration"
  type        = bool
  default     = false
}

variable "state" {
  description = "state variable"
  type        = string
  default     = null
}

variable "git" {
  description = "git variable"
  type        = string
  default     = "terraform-dmv"
}