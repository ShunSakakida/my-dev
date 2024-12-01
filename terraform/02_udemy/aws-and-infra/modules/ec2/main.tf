resource "tls_private_key" "main" {
  algorithm = "RSA"
  rsa_bits  = 2048
}
resource "aws_key_pair" "main" {
  key_name   = "${var.prefix}-key"
  public_key = tls_private_key.main.public_key_openssh
}

resource "local_file" "private_key" {
  content  = tls_private_key.main.private_key_pem
  filename = "${path.module}/keys/${var.prefix}-key.pem"
}

resource "aws_security_group" "main" {
  vpc_id = var.vpc_id

  # インバウンド
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  // すべてのIPからのSSH接続を許可
  }

  # アウトバウンド
  # egress {}

  tags = {
    Name = "${var.prefix}-allow-ssh-http"
  }
}

resource "aws_instance" "example" {
  ami                         = "ami-023ff3d4ab11b2525" # Amazon Linux 2 AMI
  instance_type               = "t2.micro"
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true
  key_name                    = aws_key_pair.main.key_name

  vpc_security_group_ids      = [aws_security_group.main.id]

  tags = {
    Name = "${var.prefix}-ec2"
  }
}
