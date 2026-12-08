resource "aws_instance" "teflon" {
  instance_type          = var.instance_type
  ami                    = "ami-03131b864b200af53"
  vpc_security_group_ids = [aws_security_group.teflon.id]
  subnet_id              = aws_subnet.teflon.id
  key_name               = var.key-pair
  user_data              = file("${path.module}/web.sh")

  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name = var.tag
  }
}