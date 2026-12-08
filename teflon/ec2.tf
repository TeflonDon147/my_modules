resource "aws_instance" "teflon" {
  instance_type          = var.instance_type
  ami                    = "ami-03131b864b200af53"
  vpc_security_group_ids = [aws_security_group.teflon.id]
  subnet_id              = aws_subnet.teflon.id
  key_name               = var.key_pair
  user_data              = file("${path.module}/web.sh")
  ebs_optimized          = true
  monitoring             = true

  # Associate IMDS settings directly with this EC2 instance
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = var.tag
  }
}