resource "aws_route_table" "teflon" {
  vpc_id = aws_vpc.teflon.id

  route {
    cidr_block = var.rt_cidr_block
    #gateway_id = aws_internet_gateway.teflon.id
  }

  tags = {
    Name = "maya_rt"
  }
}

resource "aws_route_table_association" "teflon" {
  subnet_id      = aws_subnet.teflon.id
  route_table_id = aws_route_table.teflon.id
}