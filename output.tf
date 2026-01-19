output "publicsubnetid" {
  value = aws_subnet.DemoPublicSubnet.*.id
}

output "PublicSubnet1id" {
  value = aws_subnet.DemoPublicSubnet.0.id
}