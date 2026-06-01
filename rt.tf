resource "aws_route_table_association" "public-subnets" {
  #  count          = 3
  count          = length(var.public_cidr_block)
  subnet_id      = element(aws_subnet.public-subnet.*.id, count.index + 1)
  route_table_id = element(aws_route_table.public-route-table.*.id, count.index + 1)
}

resource "aws_route_table_association" "private-subnets" {
  #  count          = 3
  count          = length(var.private_cidr_block)
  subnet_id      = element(aws_subnet.private-subnet.*.id, count.index + 1)
  route_table_id = element(aws_route_table.private-route-table.*.id, count.index + 1)
}
