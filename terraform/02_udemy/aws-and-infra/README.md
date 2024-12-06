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
- aLL)o6!B&wqHuqszPG