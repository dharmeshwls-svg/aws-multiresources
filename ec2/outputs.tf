# ec2/outputs.tf
# Outputs for EC2 module resources, such as ALB DNS names and launch template IDs.
# Output for web ALB DNS name
output "web_alb_dns_name" {
  value       = aws_alb.web-alb.dns_name
  description = "DNS name of the web Application Load Balancer"
}

# Output for app ALB DNS name
output "app_alb_dns_name" {
  value       = aws_alb.app-alb.dns_name
  description = "DNS name of the app Application Load Balancer"
}
output "web_launch_template_id" {
  value       = aws_launch_template.web.id
  description = "ID of the web launch template"
}
output "app_launch_template_id" {
  value       = aws_launch_template.app.id
  description = "ID of the app launch template"
}