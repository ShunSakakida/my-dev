Nebula Store — モダンEC UI (静的デモ)
================================================

機能
----
- モダンでミニマルなUI（Tailwind CSS CDN）
- レスポンシブ対応（モバイル/タブレット/デスクトップ）
- 商品一覧グリッド、カテゴリ切替、検索、並び替え
- クイックビュー（商品詳細モーダル）
- カートドロワー（追加/削除/数量変更、小計計算）
- ダークモード切替（localStorageに保存）
- 画像やデータはデモ用（Unsplashの画像URL）

ファイル構成
------------
- `index.html`: 画面本体（Tailwind CDNを使用）
- `js/app.js`: UIロジック（商品表示/検索/ソート/カート/モーダル等）
- `docker-compose.yml`: 必要なら静的サーバで配信するため（任意）

動かし方
--------
最も簡単な方法は、ローカルで静的に配信することです。以下のいずれかを利用してください。

1) VS Code の Live Server 等を使う
- `web-ui/index.html` を右クリック → 「Open with Live Server」

2) Node.js の http-server を使う
```bash
npx --yes http-server .
```
出力されたURLにアクセスして `web-ui/index.html` を開いてください。

3) Python の簡易サーバを使う
```bash
python3 -m http.server 8080
```
ブラウザで `http://localhost:8080/web-ui/index.html` にアクセス。

メモ
----
- TailwindはCDN版を使用しているためビルド不要です。
- 画像は外部CDNを参照するため、オフライン環境では代替テキストのみ表示されます。
- 購入フローやログインはデモのため未実装です。必要に応じてSPA/SSRフレームワーク（Next.js等）へ発展可能です。


