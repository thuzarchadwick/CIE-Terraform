
variable "owner" {
  type        = string
  description = "Owner tag to which the artifacts belong"
  default     = "thuzar"
}

variable "aws_virginia_region" {
  type        = string
  description = "AWS Region for Virginia image"
  default     = "us-east-1"
}

variable "aws_ohio_region" {
  type        = string
  description = "AWS Region for Ohio image"
  default     = "us-east-2"
}

variable "aws_canada_region" {
  type        = string
  description = "AWS Region for Ohio image"
  default     = "ca-central-1"
}

variable "aws_instance_type" {
  type        = string
  description = "Instance Type for Image"
  default     = "t3.micro"
}
