# Backend

バックエンドAPIアプリケーション

## 技術スタック

- Go 1.21
- 標準ライブラリのみを使用

## 概要

シンプルなREST APIサーバー。CRUD操作のREAD機能を提供。
ECS Fargateにデプロイし、API Gateway経由でアクセスする構成を想定。

## エンドポイント

- `GET /health`: ヘルスチェック
- `GET /items`: アイテム一覧取得

## 実行方法

```bash
go run main.go
```

デフォルトポート: 8080