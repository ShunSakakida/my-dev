resource "aws_db_subnet_group" "main" {
  name       = "${var.prefix}-subnet-group"
  description = "DB Subnet Group for ${var.prefix}"
  subnet_ids = var.subnet_ids

  tags = {
    Name = "${var.prefix}-db-subnet-group"
  }
}

resource "aws_db_parameter_group" "main" {
  name   = "${var.prefix}-db-parameter-group"
  family = "mysql8.0"  // 使用するDBエンジンのバージョンに合わせて指定

  tags = {
    Name = "${var.prefix}-db-parameter-group"
  }
}

resource "aws_db_option_group" "example" {
  name                     = "${var.prefix}-db-option-group"
  engine_name              = "mysql"  // 使用するDBエンジンを指定
  major_engine_version     = "8.0"    // メジャーエンジンバージョンを指定
  tags = {
    Name = "${var.prefix}-db-option-group"
  }
}


resource "aws_db_instance" "main" {
  allocated_storage       = 20
  engine                  = "mysql"
  identifier              = "${var.prefix}-web"
  username                = "root"// マスターユーザー名
  password                = "password"
  instance_class          = "db.t3.micro" # インスタンスタイプ
  multi_az                = false  // スタンバイインスタンスを作成しない
  db_subnet_group_name    = aws_db_subnet_group.main.name # DBサブネットグループ
  publicly_accessible     = false  // パブリックアクセスを許可しない
  vpc_security_group_ids  = [var.security_group_db_id]
  availability_zone       = local.availability_zone_1a
  parameter_group_name    = aws_db_parameter_group.main.name
  option_group_name       = aws_db_option_group.example.name
  backup_retention_period = 30 // 自動バックアップを有効にし、30日間保持
  backup_window           = "19:00-20:00"
  tags = {
    Name = "${var.prefix}-web"
  }
}

# CREATE DATABASE kst_sakakida_infra DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
# CREATE USER 'kst_sakakida_infra'@'%' IDENTIFIED BY 'password';
# GRANT ALL ON kst_sakakida_infra.* TO 'kst_sakakida_infra'@'%';
# FLUSH PRIVILEGES;
# SELECT user, host FROM mysql.user;