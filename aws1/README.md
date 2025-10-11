# overview

awsを学習している。
cognitoとapigatewayをちゃんと理解したい。
加えてELBやECSも絡めたな。

アプリを作って学習しましょう。

インフラの学習がメインなので、動かすアプリは簡単なものでOKとする。
まずはCRUDでREADするようなアプリを作って、次にdevopsで改善するイメージでいこう。

## 学習プロセス

インフラの学習がメインであるため、同じインフラ作成に関して以下の3回で環境構築を行う。

- AWSコンソール上で操作
- Terraform
- CDKTF（TypeScript）

同じ構成を異なる手法で行うことで、知識の定着を狙う。
また、コンソールでの操作とコードが一致することを確認する。

## プロジェクト構成

```
aws1/
├── backend/       # バックエンドAPI (Go)
├── frontend/      # フロントエンドアプリ (TypeScript)
├── infra/         # インフラ構成
│   ├── console/   # AWSコンソール操作手順
│   ├── terraform/ # Terraform構成
│   └── cdktf/     # CDKTF (TypeScript)構成
└── docs/          # ドキュメント
```

## 技術

### backend

- Golang


### frontend

- TypeScript


### infra

- Cognito
- API Gateway
- ELB
- ECS Fargate
