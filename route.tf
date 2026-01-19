resource "aws_route_table" "DemoFunctionPublicRTB" {
  vpc_id = aws_vpc.DemoFunctionVPC.id
  tags = {
    "Name" = "${var.vpc_name}-PublicRTB"
  }
  route {
    gateway_id = aws_internet_gateway.DemoFunctionIGW.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table_association" "DemoFunctionPublicSubnetAssociation" {
  count          = length(var.PublicSubnet_CIDR)
  route_table_id = aws_route_table.DemoFunctionPublicRTB.id
  subnet_id      = element(aws_subnet.DemoPublicSubnet.*.id, count.index)
}

resource "aws_route_table" "DemoFunctionPrivateRTB" {
  vpc_id = aws_vpc.DemoFunctionVPC.id
  tags = {
    "Name" = "${var.vpc_name}-PrivateRTB"
  }
}

resource "aws_route_table_association" "DemoFunctionPrivateSubnetAssociation" {
  count          = length(var.PrivateSubnet_CIDR)
  route_table_id = aws_route_table.DemoFunctionPrivateRTB.id
  subnet_id      = element(aws_subnet.DemoPrivateSubnet.*.id, count.index)
}