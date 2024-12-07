## 51 Wordpressのインストール
https://www.udemy.com/course/aws-and-infra/learn/lecture/15304394#overview


### phpとwordpressのインストール
https://qiita.com/tomoya0117/items/ec96b7d2f0d8de2f2a1c


### apacheの設定
```
sudo cp -r * /var/www/html/
sudo chown apache:apache /var/www/html -R
sudo systemctl restart httpd.service
```

## 52 Wordpressの設定
https://www.udemy.com/course/aws-and-infra/learn/lecture/15304398#overview

### 設定画面へアクセス
http://mydev-webkida.com/wp-admin/setup-config.php

### データベースの設定
- データベース名: kst_sakakida_infra
- ユーザー名: kst_sakakida_infra
- パスワード: kst-sakakida-web.cxyscmia6psh.ap-northeast-1.rds.amazonaws.com

### サイト設定
- admin

## WPからS3参照はやらない

## S3にファイルおいて、cloudfront（CDN）にキャッシュさせる

### ACM発行
ACM発行後、route53にCNAMEレコードを作成してDNS認証

### CloudFrontの設定
ディストリビューションを作成し、カスタムドメインを設定（ACMの証明書を指定）  
カスタムドメイン：static.mydev-webkida.com
ディストリビューションドメイン：d123456789.cloudfront.net

### route53の設定
static.mydev-webkida.com へのリクエストを cloudfrontのドメイン名にルーティング
