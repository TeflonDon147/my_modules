resource "aws_instance" "teflon" {
  instance_type          = "t3.micro"
  ami                    = "ami-03131b864b200af53"
  #vpc_security_group_ids = [aws_security_group.teflon.id]
  #subnet_id              = aws_subnet.teflon.id
  key_name               = "maya"
  #user_data              = file("web.sh")

  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name = "maya"
  }
}