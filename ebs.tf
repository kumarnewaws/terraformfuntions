resource "aws_ebs_volume" "DemoFunctionEBS" {
  count             = var.env == "dev" ? 1 : 2
  availability_zone = element(var.az, count.index)
  size              = 2
  tags = {
    Name = "${var.vpc_name}-EBS-${count.index + 1}"
  }
  type       = "gp2"
  depends_on = [aws_instance.DemoPublicInstance]
}
