# ec2/main.tf
# Manages EC2-related resources: launch templates, Auto Scaling Groups, ALBs, and target groups.
# Applies tags and user data to instances.

# Local variables for tags 

locals {
  tags = {
    Owner       = "team name"
    Environment = terraform.workspace
    Project     = "Multi-Tier-App"
    CostCenter  = "IT"
  }
}


resource "aws_alb" "web-alb" {
  # Description: Application Load Balancer for the web tier
  name               = "web-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.web-elb-sg]
  subnets            = var.subnet_id

  enable_deletion_protection = false

  tags = merge(
    local.tags,
    {
      Name = "web-alb"
    }
  )

}

resource "aws_lb_target_group" "web-tg" {
  # Description: Target group for web ALB
  name     = "web-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path                = "/index.html"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
    matcher             = "200-399"
  }

  tags = merge(
    local.tags,
    {
      Name = "web-tg"
    }
  )

}
resource "aws_lb_listener" "http" {
  # Description: Listener for web ALB
  load_balancer_arn = aws_alb.web-alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.web-tg.arn
  }

}



resource "aws_autoscaling_group" "web" {
  # Description: Auto Scaling Group for web instances

  min_size                  = var.min_size
  max_size                  = var.max_size
  desired_capacity          = var.desired_capacity
  vpc_zone_identifier       = var.subnet_id
  health_check_type         = "ELB"
  health_check_grace_period = 300
  target_group_arns         = [aws_lb_target_group.web-tg.arn]

  launch_template {
    id      = aws_launch_template.web.id
    version = "$Latest"

  }

  tag {
    key                 = "Name"
    value               = "webserver-instance"
    propagate_at_launch = true
  }
}

# Launch template for web instances

resource "aws_launch_template" "web" {
  # Description: Launch template for web instances
  name                   = "web-launch-template"
  image_id               = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [var.web-ec2-sg]

  user_data = file("${path.module}/webserver.sh")



  lifecycle {
    create_before_destroy = true
  }

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.tags,
      {
        Name = "webserver-instance"
      }
    )
  }
}


# application layer


resource "aws_alb" "app-alb" {
  # Description: Application Load Balancer for the app tier
  name               = "app-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.app-elb-sg]
  subnets            = var.subnet_id

  enable_deletion_protection = false

  tags = merge(
    local.tags,
    {
      Name = "app-alb"
    }
  )

}

# app target group

resource "aws_lb_target_group" "app-tg" {
  # Description: Target group for app ALB
  name     = "app-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path                = "/index.html"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
    matcher             = "200-399"
  }

  tags = merge(
    local.tags,
    {
      Name = "app-tg"
    }
  )

}

# app listener

resource "aws_lb_listener" "app_http" {
  # Description: Listener for app ALB
  load_balancer_arn = aws_alb.app-alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app-tg.arn
  }

}

# Launch template for app instances

resource "aws_launch_template" "app" {
  # Description: Launch template for app instances
  name                   = "app-launch-template"
  image_id               = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [var.app-ec2-sg]

  # user_data = base64encode(<<-EOF
  #               #!/bin/bash
  #               sudo apt-get update -y
  #               sudo apt-get install -y apache2
  #               sudo systemctl start apache2
  #               sudo systemctl enable apache2
  #               echo "<h1>Welcome to the App Server</h1>" | sudo tee /var/www/html/index.html
  #               EOF
  # )


  lifecycle {
    create_before_destroy = true
  }

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.tags,
      {
        Name = "appserver-instance"
      }
    )
  }
}

# Auto Scaling group for app instances

resource "aws_autoscaling_group" "app" {
  # Description: Auto Scaling Group for app instances

  min_size                  = var.min_size
  max_size                  = var.max_size
  desired_capacity          = var.desired_capacity
  vpc_zone_identifier       = var.subnet_id
  health_check_type         = "ELB"
  health_check_grace_period = 300
  target_group_arns         = [aws_lb_target_group.app-tg.arn]

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"

  }

  tag {
    key                 = "Name"
    value               = "appserver-instance"
    propagate_at_launch = true
  }
}







