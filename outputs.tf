# outputs.tf
# Defines outputs for VPC, instance IDs, ALB DNS names, and launch template IDs.
# Exposes key resource attributes for use outside this configuration.

output "dev_vpc" {
  value = data.aws_vpc.dev_vpc.id

}
# output "subnet_ids" {
#   value = data.aws_subnets.selected.ids
# }
# output "aws_caller_identity" {
#   value = data.aws_caller_identity.current

# }
# output "aws_availability_zones" {
#   value = data.aws_availability_zones.available.names

# }

output "web_instance_ids" {
  depends_on = [module.ec2]
  value      = data.aws_instances.web_instances.ids
}
output "app_instance_ids" {
  depends_on = [module.ec2]
  value      = data.aws_instances.app_instances.ids
}
output "eb_alb_dns_name" {
  value = module.ec2.web_alb_dns_name

}
output "app_alb_dns_name" {
  value = module.ec2.app_alb_dns_name

}
output "app_launch_template_id" {
  value = module.ec2.app_launch_template_id

}
output "web_launch_template_id" {
  value = module.ec2.web_launch_template_id

}
output "web-elb-sg" {
  value = module.aws_security_group.web-elb-sg

}
output "web-ec2-sg" {
  value = module.aws_security_group.web-ec2-sg

}
output "app-elb-sg" {
  value = module.aws_security_group.app-elb-sg

}
output "app-ec2-sg" {
  value = module.aws_security_group.app-ec2-sg

}
