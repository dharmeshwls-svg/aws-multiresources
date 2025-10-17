# securitygroup/main.tf
# Defines security groups and rules for web and app tiers.

# Description: Security group for the web ELB
resource "aws_security_group" "web-elb-sg" {
  name        = "web-elb-sg"
  description = "Security group for web servers"
  vpc_id      = var.vpc_id


  tags = {
    Name = "web-elb-sg"
  }


}




# Description: Allow HTTP ingress from the internet to web ELB
resource "aws_security_group_rule" "allow_web_form_internet" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.web-elb-sg.id
  description       = "Allow traffic from internet to web servers"
}

# Description: Allow egress from web ELB to web EC2
resource "aws_security_group_rule" "traffic_to_web_ec2" {
  type                     = "egress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = aws_security_group.web-elb-sg.id
  source_security_group_id = aws_security_group.web-ec2-sg.id
  description              = "Allow traffic from web EC2 to app ELB"

}


# Description: Security group for web EC2 instances
resource "aws_security_group" "web-ec2-sg" {
  name        = "web-ec2-sg"
  description = "Security group for web servers"
  vpc_id      = var.vpc_id

  tags = {
    Name = "web-ec2-sg"
  }


}
# Description: Allow HTTP ingress from web ELB to web EC2
resource "aws_security_group_rule" "web_ec2_from_web_elb" {
  type                     = "ingress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  security_group_id        = aws_security_group.web-ec2-sg.id
  source_security_group_id = aws_security_group.web-elb-sg.id
  description              = "Allow traffic from web ELB to app ELB"

}

# Description: Allow egress from web EC2 to app ELB
resource "aws_security_group_rule" "web_ec2_to_app_elb" {
  type                     = "egress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  security_group_id        = aws_security_group.web-ec2-sg.id
  source_security_group_id = aws_security_group.app-elb-sg.id
  description              = "Allow traffic from web EC2 to app ELB"

}


# Description: Security group for the app ELB
resource "aws_security_group" "app-elb-sg" {
  name        = "app-elb-sg"
  description = "Security group for app servers"
  vpc_id      = var.vpc_id

  tags = {
    Name = "app-elb-sg"
  }

  #   ingress {
  #     from_port   = 8080
  #     to_port     = 8080
  #     protocol    = "tcp"
  #     security_groups = [aws_security_group.web-ec2-sg.id]

  #   }
  #   egress {
  #     from_port   = 8080
  #     to_port     = 8080
  #     protocol    = "tcp"
  #     security_groups = [aws_security_group.app-ec2-sg.id]
  # }
}

# Description: Allow HTTP ingress from web EC2 to app ELB
resource "aws_security_group_rule" "from_web_ec2" {
  type                     = "ingress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  security_group_id        = aws_security_group.app-elb-sg.id
  source_security_group_id = aws_security_group.web-ec2-sg.id
  description              = "Allow traffic from web EC2 to app ELB"

}

# Description: Allow egress from app ELB to app EC2
resource "aws_security_group_rule" "appelb_to_appec2" {
  type                     = "egress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  security_group_id        = aws_security_group.app-elb-sg.id
  source_security_group_id = aws_security_group.app-ec2-sg.id
  description              = "Allow traffic from app ELB to app EC2"

}

# Description: Security group for app EC2 instances
resource "aws_security_group" "app-ec2-sg" {
  name        = "app-ec2-sg"
  description = "Security group for app servers"
  vpc_id      = var.vpc_id

  tags = {
    Name = "app-ec2-sg"
  }

  #   ingress {
  #     from_port   = 8080  
  #     to_port     = 8080
  #     protocol    = "tcp"
  #     security_groups = [aws_security_group.app-elb-sg.id]

  #   }
  #   egress {
  #     from_port   = 8080
  #     to_port     = 8080
  #     protocol    = "tcp"
  #     self = true
  # }
}

# Description: Allow HTTP ingress from app ELB to app EC2
resource "aws_security_group_rule" "app_ec2_from_app_elb" {
  type                     = "ingress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  security_group_id        = aws_security_group.app-ec2-sg.id
  source_security_group_id = aws_security_group.app-elb-sg.id
  description              = "Allow traffic from app ELB to app EC2"

}
# Description: Allow egress from app EC2 to itself
resource "aws_security_group_rule" "app_ec2_to_itself" {
  type              = "egress"
  from_port         = 8080
  to_port           = 8080
  protocol          = "tcp"
  security_group_id = aws_security_group.app-ec2-sg.id
  self              = true
  description       = "Allow traffic from app EC2 to itself"
}      