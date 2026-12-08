resource "aws_internet_gateway" "teflon" {
  vpc_id = aws_vpc.teflon.id

  tags = {
    Name = "diana_igw"
  }
}