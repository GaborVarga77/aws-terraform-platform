variable "region" {
  description = "AWS region for the state bucket and shared resources"
  type        = string
  default     = "eu-west-1"

  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-[0-9]$", var.region))
    error_message = "region must look like an AWS region, for example eu-west-1."
  }
}

variable "project_name" {
  description = "Short project name used in resource names and tags"
  type        = string
  default     = "aws-terraform-platform"
}

variable "state_bucket_name" {
  description = "Globally unique name of the S3 bucket that stores Terraform state"
  type        = string
  default     = "gaborvarga77-tf-platform-state"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.state_bucket_name))
    error_message = "Bucket name must be 3-63 characters: lowercase letters, numbers, dots and hyphens, starting and ending with a letter or number."
  }
}
