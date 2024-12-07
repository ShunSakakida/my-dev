resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "${var.prefix}-vpc"
  }
}

# パブリックサブネット1
resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.10.0/24"
    availability_zone = local.availability_zone_1a
    tags = {
        Name = "${aws_vpc.main.tags["Name"]}-public-${local.subnet_suffix_1a}"
    }
}

# パブリックサブネット2：冗長化
resource "aws_subnet" "public_subnet2" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.11.0/24"
    availability_zone = local.availability_zone_1c
    tags = {
        Name = "${aws_vpc.main.tags["Name"]}-public-${local.subnet_suffix_1c}"
    }
}


# プライベートサブネット1
resource "aws_subnet" "private_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.20.0/24"
    availability_zone = local.availability_zone_1a
    tags = {
        Name = "${aws_vpc.main.tags["Name"]}-private-${local.subnet_suffix_1a}"
    }
}


# プライベートサブネット2
resource "aws_subnet" "private_subnet2" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.21.0/24"
    availability_zone = local.availability_zone_1c
    tags = {
        Name = "${aws_vpc.main.tags["Name"]}-private-${local.subnet_suffix_1c}"
    }
}


resource "aws_internet_gateway" "main" {
    vpc_id = aws_vpc.main.id # VPCにアタッチ
    tags = {
        Name = "${aws_vpc.main.tags["Name"]}-igw"
    }
}

# IGWとVPCを紐づけるルートテーブルの作成
resource "aws_route_table" "public_route_table" {
    vpc_id = aws_vpc.main.id

    # 10.0.0.0/16 local ： VPC内のルーティング（このルーティングはデフォルトで設定されている）
    # 0.0.0.0/0   IGW   ： デフォルトルート ⇔ インターネットへのルーティング（0.0.0.0/0は全てのIPアドレスを表す）

    # デフォルトルート
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.main.id
    }
    tags = {
        Name = "${aws_vpc.main.tags["Name"]}-public-route-table"
    }
}

# サブネットの関連付け
# ルートテーブルをpublic_subnetにアタッチ
#   パブリックサブネットにインターネット公開の設定がされる
resource "aws_route_table_association" "public_subnet_association" {
    subnet_id      = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.public_route_table.id
}
resource "aws_route_table_association" "subnet2_association" {
    subnet_id      = aws_subnet.public_subnet2.id
    route_table_id = aws_route_table.public_route_table.id
}