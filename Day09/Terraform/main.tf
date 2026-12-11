terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_launch_template" "pathnex" {
  name_prefix   = "pathnex-day09-"
  image_id      = var.ami_id
  instance_type = var.instance_type

  vpc_security_group_ids = var.security_group_ids

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name        = "Pathnex-Day09-EC2"
      Environment = "Learning"
    }
  }
}

resource "aws_autoscaling_group" "pathnex" {
  name                = "pathnex-day09-asg"
  min_size            = 1
  max_size            = 2
  desired_capacity    = 1
  vpc_zone_identifier = var.subnet_ids

  launch_template {
    id      = aws_launch_template.pathnex.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "Pathnex-Day09-ASG"
    propagate_at_launch = true
  }
}
