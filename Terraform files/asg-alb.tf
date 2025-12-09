provider "aws" {
    region = "eu-north-1"
}

## Security Group

resource "aws_security_group" "aws_sg" {     # to create security group
  name        = "sg_name"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.my_vpc.id

    ingress {                               # inbound rule
    from_port   = 80  
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    }

    egress {                               # outbound rule
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    }
  
    tags = {
    env = "dev"
  }
}


## VPC 

resource "aws_vpc" "my_vpc" {
    cidr_block = "10.0.0.0/16"

    tags = {
        name="my-vpc"
    }
}

##Subnets 

resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = "10.0.0.0/17"
  availability_zone       = "eu-north-1a" 
   map_public_ip_on_launch = true

  tags = {
    Name = "public_subnet"
  }
}

resource "aws_subnet" "public_subnet_1" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = "10.0.128.0/17"
  availability_zone       = "eu-north-1b"  
  map_public_ip_on_launch = true
   
  tags = {
    Name = "public_subnet"
  }
}

## InterGateway

resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id

  tags = {
    Name = "my_igw"
    env="dev"
  }
}

## Target Group 

resource "aws_lb_target_group" "my_target_group" {
  name = "my-target-group"
  port = "80"
  protocol = "HTTP"
  vpc_id = aws_vpc.my_vpc.id


  health_check {
    
    path = "/"
    protocol = "HTTP"
  }
}

## Application Load Balancer

resource "aws_lb" "my_alb" {
  name = "my-alb"
  internal = false
  load_balancer_type = "application"
  security_groups = [
    aws_security_group.aws_sg.id 
    ]

  subnets = [
  aws_subnet.public_subnet.id ,
   aws_subnet.public_subnet_1.id
  ] 

}

# Listener 

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.my_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.my_target_group.arn
  }
}

## Launch Template 

resource "aws_launch_template" "my_template" {
  name_prefix = "my-template"
  image_id    = "ami-0fa91bc90632c73c9"    #  AMI ID
  instance_type = "t3.micro"
  key_name      = "Ubkey"                 
  vpc_security_group_ids = [
    aws_security_group.aws_sg.id
    ]

  user_data = base64encode(<<EOF
#!/bin/bash
sudo apt update -y
sudo apt install nginx -y
echo "<h1>Hello thia is my ASG + ALB file </h1>" > /var/www/html/index.html
EOF
  )

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "example-asg-instance"
    }
  }
}

## Autoscaling Group

resource "aws_autoscaling_group" "my_asg" {
    name = "my-autoscaling_group"
    launch_template {
    id      = aws_launch_template.my_template.id
    version = "$Latest"
  }

  min_size         = 1
  max_size         = 3
  desired_capacity = 2

  vpc_zone_identifier = [
    aws_subnet.public_subnet.id ,
   aws_subnet.public_subnet_1.id
  ]

  target_group_arns = [aws_lb_target_group.my_target_group.arn]

  tag {
    key                 = "Name"
    value               = "example-asg"
    propagate_at_launch = true
  }
  
}

## to attach alb with asg 

resource "aws_autoscaling_attachment" "my_asg_attachmnet" {
    autoscaling_group_name = aws_autoscaling_group.my_asg.id
  lb_target_group_arn    = aws_lb_target_group.my_target_group.arn
  
}