variable "aws_region" {
  description = "AWS Region to deploy resources"
  type        = string
  default     = "ap-southeast-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of the AWS SSH Key Pair. Leave empty to deploy without a key (you can still connect using AWS Systems Manager Session Manager or EC2 Instance Connect)"
  type        = string
  default     = ""
}

variable "lab_name" {
  description = "Prefix for naming resources in this lab"
  type        = string
  default     = "cloudwatch-agent-lab"
}
