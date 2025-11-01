terraform {
#   backend "s3" {
#     bucket         = "your-bucket-name"      # Stateファイルを保存するS3バケット
#     key            = "terraform/state.tfstate"  # バケット内のファイルパス
#     region         = "ap-northeast-1"       # バケットのリージョン
#     dynamodb_table = "your-table-name"      # Stateロック用のDynamoDBテーブル
#     encrypt        = true                    # 暗号化の有効化
#   }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-northeast-1"
}