// EC2インスタンスの作成
resource "aws_instance" "web" {
  ami           = "ami-023ff3d4ab11b2525" # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  subnet_id     = var.subnet_id
  associate_public_ip_address = true # パブリックIPを付与
  security_groups = var.security_groups
  tags = {
    Name = "${var.prefix}-web-server"
  }
}