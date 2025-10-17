# variables.tf
# Declares input variables for the root module, including VPC, subnets, security groups, and instance settings.

variable "vpc_id" {
  description = "The ID of the VPC where the EC2 instance will be deployed."
  type        = string
  default     = ""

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

variable "instance_type" {
  description = "The type of instance to use for the EC2 instance."
  type        = string
  default     = "t3.micro"
}
variable "min_size" {
  description = "Minimum size of the Auto Scaling group"
  type        = number
  default     = "1"
}
variable "max_size" {
  description = "Maximum size of the Auto Scaling group"
  type        = number
  default     = "1"
}
variable "desired_capacity" {
  description = "Desired capacity of the Auto Scaling group"
  type        = number
  default     = "1"
}