## Wordpressのインストール

https://qiita.com/tomoya0117/items/ec96b7d2f0d8de2f2a1c


### apacheの設定
```
sudo cp -r * /var/www/html/
sudo chown apache:apache /var/www/html -R
sudo systemctl restart httpd.service
```
