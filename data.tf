# Fetch the latest Ubuntu latest AMI

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-*-20.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

data "aws_vpc" "dev_vpc" {
  tags = {
    Env = "dev"
  }
}
data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  filtered_azs = [for az in data.aws_availability_zones.available.names : az if az != "us-east-1e"]
}

# Create a data source for each allowed AZ to get a subnet in that AZ
data "aws_subnet" "filtered" {
  for_each = toset(local.filtered_azs)
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.dev_vpc.id]
  }
  filter {
    name   = "availability-zone"
    values = [each.key]
  }
}

locals {
  filtered_subnets = [for s in values(data.aws_subnet.filtered) : s.id]
}
# data "aws_subnets" "subnet_ids" {
# 	filter {
# 		name   = "vpc-id"
# 		values = [var.vpc_id]
# 	}
# }

data "aws_subnets" "selected" {

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.dev_vpc.id]
  }
}
data "aws_caller_identity" "current" {

}

data "aws_instances" "app_instances" {
  filter {
    name   = "tag:Name"
    values = ["appserver-instance"]
  }


}

data "aws_instances" "web_instances" {
  filter {
    name   = "tag:Name"
    values = ["webserver-instance"]
  }

}
# data "aws_alb" "web-alb" {
#   name = "web-alb"

# }
# data "aws_alb" "app-alb" {
#   name = "app-alb"

# }