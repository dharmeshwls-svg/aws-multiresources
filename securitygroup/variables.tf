# securitygroup/variables.tf
# Declares input variables for the security group module.

variable "vpc_id" {
  description = "The ID of the VPC where the EC2 instance will be deployed."
  type        = string

}
