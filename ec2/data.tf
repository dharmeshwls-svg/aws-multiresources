# ec2/data.tf
# Data sources for querying EC2 instances and other AWS resources for the EC2 module.


# data "aws_instances" "asg_instances" {
#     instance_state_names = ["running"]
#   filter {
#     name   = "tag:aws:autoscaling:groupName"
#     values = ["data.aws_autoscaling_group.web.name"]
#   }
# }

# data "aws_instances" "asg_instances" {
#   filter {
#     name   = "tag:Name"
#     values = ["webserver-instance"]
#   }
# }
# data "aws_instances" "asg_instances" {
#   filter {
#     name   = "tag:Name"
#     values = ["appserver-instance"]
#   }
# }

data "aws_instances" "web_instances" {
  # No filters for debugging: return all instances
}

data "aws_instances" "app_instances" {
  #   filter {
  #     name   = "tag:Name"
  #     values = ["appserver-instance"]
  #   }

  #instance_state_names = ["running"]
}
