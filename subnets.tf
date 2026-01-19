resource "aws_subnet" "DemoPublicSubnet" {
  count                   = length(var.PublicSubnet_CIDR)
  vpc_id                  = aws_vpc.DemoFunctionVPC.id
  cidr_block              = element(var.PublicSubnet_CIDR, count.index)
  availability_zone       = element(var.az, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-PublicSubnet-${count.index + 1}"
  }
}

resource "aws_subnet" "DemoPrivateSubnet" {
  count                   = length(var.PrivateSubnet_CIDR)
  vpc_id                  = aws_vpc.DemoFunctionVPC.id
  cidr_block              = element(var.PrivateSubnet_CIDR, count.index)
  availability_zone       = element(var.az, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-PrivateSubnet-${count.index + 1}"
  }
}