# main.tf
# Root Terraform configuration for AWS multi-resource deployment.
# Wires together modules, data sources, and variables for the environment.

# EC2 Module
module "ec2" {
  source             = "./ec2"
  ami_id             = data.aws_ami.ubuntu.id # Use the fetched AMI ID   
  instance_type      = var.instance_type
  subnet_id          = local.filtered_subnets # Only subnets in supported AZs
  availability_zones = local.filtered_azs
  web-ec2-sg         = module.aws_security_group.web-ec2-sg
  web-elb-sg         = module.aws_security_group.web-elb-sg
  app-elb-sg         = module.aws_security_group.app-elb-sg
  app-ec2-sg         = module.aws_security_group.app-ec2-sg
  min_size           = var.min_size
  max_size           = var.max_size
  desired_capacity   = var.desired_capacity
  vpc_id             = data.aws_vpc.dev_vpc.id

}

module "aws_security_group" {
  source = "./securitygroup"
  vpc_id = data.aws_vpc.dev_vpc.id
}