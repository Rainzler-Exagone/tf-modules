variable "name" {
  type        = string
  description = "Site name, used in paths and page titles."
}

variable "environment" {
  type        = string
  description = "Deployment environment."

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "environment must be dev, stage, or prod."
  }
}

variable "pages" {
  type        = list(string)
  description = "Page names to render."
  default     = ["index"]
}
