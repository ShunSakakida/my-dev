# 前提： S3,DynamoDBがあること
terraform {
  # backend：stateファイルをどこに置くか：変数をできない
  backend "s3" {                                         # S3にstateファイルを置く
    bucket         = "kst-sakakida-tf-for-state"         # ファイルを置くバケット名
    key            = "terraform/state/terraform.tfstate" # バケット内のパス
    region         = "ap-northeast-1"
    dynamodb_table = "kst-sakakida-tf-for-state" # DynamoDBテーブル名：ロックを行うために必要
    encrypt        = true                        # 状態ファイルの暗号化を有効にする
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "ap-northeast-1" # 東京リージョンを指定
}
