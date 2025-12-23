resource "aws_route_table_association" "private-route-table-assocation" {
  count = 2
  subnet_id      = aws_subnet.private-subnet[count.index].id
  route_table_id = aws_route_table.private_route_table.id
}


resource "aws_route_table_association" "public-route-table-assocation" {
  subnet_id      = aws_subnet.public-subnet.id
  route_table_id = aws_route_table.public-route-table.id
}
