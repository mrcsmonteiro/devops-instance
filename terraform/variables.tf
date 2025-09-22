variable "region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"

}

variable "instance_type" {
  description = "The type of EC2 instance to create"
  type        = string
  default     = "m4.large"
}

variable "ssh_key_name" {
  description = "The name of the SSH key pair"
  type        = string
  default     = "devops_key"
}