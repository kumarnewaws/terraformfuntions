resource "aws_instance" "DemoPublicInstance" {
  count                  = var.env == "dev" ? 1 : 2
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key
  subnet_id              = element(aws_subnet.DemoPublicSubnet.*.id, count.index)
  vpc_security_group_ids = [aws_security_group.demofunctionSecurity.id]
  tags = {
    "Name" = "${var.vpc_name}-Server-${count.index + 1}"
    "env"  = var.env
  }
  user_data = <<EOF
#!/bin/bash
apt update -y
apt install nginx -y
service nginx start
echo "<h1>${var.vpc_name}-WebServer-${count.index + 1}" >> /var/www/html/index.nginx-debian.html
EOF
}
