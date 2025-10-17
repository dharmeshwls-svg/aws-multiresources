# ec2/variables.tf
# Declares input variables for the EC2 module, including VPC, subnets, AMI, and security groups.

variable "vpc_id" {
  description = "The ID of the VPC where the EC2 instance will be deployed."
  type        = string

}
variable "subnet_id" {
  description = "The ID of the subnet where the EC2 instance will be deployed."
  type        = list(string)
}
variable "ami_id" {
  description = "The AMI ID to use for the EC2 instance."
  type        = string
}
variable "instance_type" {
  description = "The type of instance to use for the EC2 instance."
  type        = string
  default     = "t3.micro"
}

variable "availability_zones" {
  description = "The availability zones to use for the ELB."
  type        = list(string)
}
variable "web-ec2-sg" {
  description = "Security group for EC2 instances"
  type        = string
  default     = ""
}
variable "web-elb-sg" {
  description = "Security group for ELB"
  type        = string
  default     = ""
}
variable "app-elb-sg" {
  description = "Security group for App ELB"
  type        = string
  default     = ""

}
variable "app-ec2-sg" {
  description = "Security group for App EC2"
  type        = string
  default     = ""
}
variable "min_size" {
  description = "Minimum size of the Auto Scaling group"
  type        = number
  default     = "1"
}
variable "max_size" {
  description = "Maximum size of the Auto Scaling group"
  type        = number
  default     = "3"
}
variable "desired_capacity" {
  description = "Desired capacity of the Auto Scaling group"
  type        = number
  default     = "1"
}