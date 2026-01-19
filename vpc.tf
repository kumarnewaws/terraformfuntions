resource "aws_vpc" "DemoFunctionVPC" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    "Name" = var.vpc_name
  }
}

resource "aws_internet_gateway" "DemoFunctionIGW" {
  vpc_id = aws_vpc.DemoFunctionVPC.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
}