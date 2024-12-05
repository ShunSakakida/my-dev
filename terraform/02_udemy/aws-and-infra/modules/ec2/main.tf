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

# SSH, HTTP, HTTPSを許可するSG
resource "aws_security_group" "web" {
  vpc_id = var.vpc_id

  # インバウンド
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  // すべてのIPからのSSH接続を許可
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  // すべてのIPからのHTTP接続を許可
  }

  # アウトバウンド
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"  // すべてのプロトコルを許可
    cidr_blocks = ["0.0.0.0/0"]  // すべてのIPへの通信を許可
  }

  tags = {
    Name = "${var.prefix}-web"
  }
}

# DB接続を許可するSG
resource "aws_security_group" "db" {
  vpc_id = var.vpc_id
  tags = {
    Name = "${var.prefix}-db"
  }
}
# DB接続を許可する設定に対してWEBのSGを指定
resource "aws_security_group_rule" "allow_mysql" {
  type                     = "ingress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  security_group_id        = aws_security_group.db.id
  source_security_group_id = aws_security_group.web.id
}

resource "aws_instance" "main" {
  ami                         = "ami-023ff3d4ab11b2525" # Amazon Linux 2 AMI
  instance_type               = "t2.micro"
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true
  key_name                    = aws_key_pair.main.key_name

  vpc_security_group_ids      = [aws_security_group.web.id]

  # インスタンス起動時の実行スクリプト
  user_data = <<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo yum -y install httpd
              sudo systemctl start httpd.service
              sudo systemctl enable httpd.service
              EOF
  # https://dev.classmethod.jp/articles/Install-mysql-on-al2023-and-login/
  # mysqlコマンドインストール

  tags = {
    Name = "${var.prefix}-ec2"
  }
}


resource "aws_eip" "main" {
  vpc = true
}

resource "aws_eip_association" "main" {
  instance_id   = aws_instance.main.id
  allocation_id = aws_eip.main.id
}