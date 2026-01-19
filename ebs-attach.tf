resource "aws_volume_attachment" "DemoFunctionEBSAttach" {
  count       = var.env == "dev" ? 1 : 2
  device_name = "/dev/sdh"
  volume_id   = element(aws_ebs_volume.DemoFunctionEBS.*.id, count.index)
  instance_id = element(aws_instance.DemoPublicInstance.*.id, count.index)
  depends_on  = [aws_ebs_volume.DemoFunctionEBS]
}
