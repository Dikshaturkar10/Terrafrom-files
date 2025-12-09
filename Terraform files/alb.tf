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

resource "aws_lb" "my_alb" {
  name = "my-alb"
  internal = false
  load_balancer_type = "application"
  security_groups = [aws_security_group.aws_sg.id]
  subnets = [
  aws_subnet.public_subnet.id ,
   aws_subnet.private_subnet.id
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