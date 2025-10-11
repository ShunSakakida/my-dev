# Infrastructure

AWSインフラ構成

## 構築するリソース

- **Cognito**: ユーザー認証・認可
- **API Gateway**: APIエンドポイントの管理
- **ELB**: ロードバランサー
- **ECS Fargate**: コンテナオーケストレーション

## 学習アプローチ

同じインフラ構成を3つの異なる方法で構築し、知識の定着を図る：

1. **console/**: AWSコンソール上での手動操作
   - 各サービスの理解を深める
   - コンソールUIでの設定項目を確認

2. **terraform/**: Terraformによるインフラコード
   - HCLでの記述
   - リソース管理の自動化

3. **cdktf/**: CDKTF (TypeScript)によるインフラコード
   - プログラマブルな記述
   - TypeScriptの型安全性を活用