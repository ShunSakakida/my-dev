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