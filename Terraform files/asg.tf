
provider "aws" {
  region = "eu-north-1"
}

resource "aws_launch_template" "my_template" {
  name_prefix = "my-template"
  image_id    = "ami-0fa91bc90632c73c9"    #  AMI
  instance_type = "t3.micro"
  key_name      = "Ubkey"                  # key pair in eu-north-1
  vpc_security_group_ids = [aws_security_group.aws_sg.id]

  user_data = base64encode(<<EOF
#!/bin/bash
sudo apt update -y
sudo apt install nginx -y
echo "<h1>Hello World from ASG + ALB</h1>" > /var/www/html/index.html
EOF
  )

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "example-asg-instance"
    }
  }
}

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
   aws_subnet.private_subnet.id
  ]

  tag {
    key                 = "Name"
    value               = "example-asg"
    propagate_at_launch = true
  }
  
}