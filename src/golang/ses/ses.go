package main

import (
	"bytes"
	"context"
	"encoding/base64"
	"fmt"
	"log"
	"mime/multipart"
	"net/textproto"

	"github.com/aws/aws-sdk-go-v2/config"
	"github.com/aws/aws-sdk-go-v2/service/sesv2"
	"github.com/aws/aws-sdk-go-v2/service/sesv2/types"
)

func main() {
	// AWS SDKの設定をロード
	cfg, err := config.LoadDefaultConfig(context.TODO(), config.WithRegion("ap-northeast-1"))
	if err != nil {
		log.Fatalf("Unable to load SDK config: %v", err)
	}

	client := sesv2.NewFromConfig(cfg)

	from := "shun.sakakida@kenedix-st.com"  // 送信元メールアドレス
	to := "shun.sakakida@kenedix-st.com"    // 送信先メールアドレス
	subject := "Test Email with Attachment" // メールの件名
	bodyText := "This is the text body of the email."
	bodyHTML := "<h1>This is the HTML body of the email.</h1>"

	// 添付ファイル
	fileName := "test.txt"
	fileContent := "This is the content of the attachment file."
	encodedFileContent := base64.StdEncoding.EncodeToString([]byte(fileContent))

	// MIMEメッセージを構築
	var buf bytes.Buffer
	writer := multipart.NewWriter(&buf)

	// MIMEヘッダー
	headers := map[string]string{
		"From":    from,
		"To":      to,
		"Subject": subject,
	}
	for k, v := range headers {
		fmt.Fprintf(&buf, "%s: %s\r\n", k, v)
	}

	fmt.Fprintf(&buf, "MIME-Version: 1.0\r\nContent-Type: multipart/mixed; boundary=%s\r\n\r\n", writer.Boundary())

	// テキストパート
	textPart, _ := writer.CreatePart(textproto.MIMEHeader{
		"Content-Type": {"text/plain; charset=utf-8"},
	})
	textPart.Write([]byte(bodyText))

	// HTMLパート
	htmlPart, _ := writer.CreatePart(textproto.MIMEHeader{
		"Content-Type": {"text/html; charset=utf-8"},
	})
	htmlPart.Write([]byte(bodyHTML))

	// 添付ファイルパート
	attachmentPart, _ := writer.CreatePart(textproto.MIMEHeader{
		"Content-Type":              {"application/octet-stream"},
		"Content-Disposition":       {fmt.Sprintf("attachment; filename=\"%s\"", fileName)},
		"Content-Transfer-Encoding": {"base64"},
	})
	attachmentPart.Write([]byte(encodedFileContent))

	writer.Close()

	// SES API呼び出し
	input := &sesv2.SendEmailInput{
		Content: &types.EmailContent{
			Raw: &types.RawMessage{
				Data: buf.Bytes(),
			},
		},
		Destination: &types.Destination{
			ToAddresses: []string{to},
		},
		FromEmailAddress: &from,
	}

	// メール送信
	_, err = client.SendEmail(context.TODO(), input)
	if err != nil {
		log.Fatalf("Failed to send email: %v", err)
	}
	log.Println("Email sent successfully!")
}
