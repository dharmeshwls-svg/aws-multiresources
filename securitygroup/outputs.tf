# securitygroup/outputs.tf
# Outputs for security group resource IDs.
# output "web_elb_sg_id" {
# 	value = aws_security_group.web-elb-sg.id
# }

# output "web_ec2_sg_id" {
# 	value = aws_security_group.web-ec2.id
# }

# output "app_elb_sg_id" {
# 	value = aws_security_group.app-elb-sg.id
# }

# output "app_ec2_sg_id" {
# 	value = aws_security_group.app-ec2-sg.id
# }

# output "web-elb-sg-id" {
#   value = aws_security_group.web-elb-sg.id

# }
output "web-ec2-sg" {
  value = aws_security_group.web-ec2-sg.id

}
output "app-elb-sg" {
  value = aws_security_group.app-elb-sg.id
}
output "app-ec2-sg" {
  value = aws_security_group.app-ec2-sg.id
}
output "web-elb-sg" {
  value = aws_security_group.web-elb-sg.id
}