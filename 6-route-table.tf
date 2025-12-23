resource "aws_route_table" "public-route-table" {
  vpc_id = aws_vpc.eks_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eks_igw.id
  }


  tags = {
    Name = "Public Route Table"
  }
}


resource "aws_route_table" "private_route_table" {
  vpc_id = aws_vpc.eks_vpc.id
route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.eks_nat_gateway.id
  }
  tags = {
    Name = "private_route_table"
  }
}
