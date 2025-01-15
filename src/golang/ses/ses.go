package main

import (
	"bytes"
	"context"
	"encoding/base64"
	"encoding/csv"
	"log"
	"mime/multipart"
	"net/textproto"

	"github.com/aws/aws-sdk-go-v2/config"
	"github.com/aws/aws-sdk-go-v2/service/sesv2"
	"github.com/aws/aws-sdk-go-v2/service/sesv2/types"
	"golang.org/x/text/encoding/japanese"
	"golang.org/x/text/transform"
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
	bodyText := "This email contains a CSV file as an attachment."
	bodyHTML := "<h1>This email contains a CSV file as an attachment.</h1>"

	// CSVデータを作成
	csvData := [][]string{
		{"ID", "Name", "Age"},
		{"1", "Tanaka", "30"},
		{"2", "Suzuki", "25"},
		{"3", "Yamada", "35"},
	}

	var csvBuffer bytes.Buffer
	csvWriter := csv.NewWriter(&csvBuffer)
	err = csvWriter.WriteAll(csvData)
	if err != nil {
		log.Fatalf("Failed to write CSV data: %v", err)
	}

	// Shift_JISにエンコード
	var sjisBuffer bytes.Buffer
	writer := transform.NewWriter(&sjisBuffer, japanese.ShiftJIS.NewEncoder())
	_, err = writer.Write(csvBuffer.Bytes())
	if err != nil {
		log.Fatalf("Failed to encode to Shift_JIS: %v", err)
	}
	writer.Close()

	// Base64エンコード
	encodedCSV := base64.StdEncoding.EncodeToString(sjisBuffer.Bytes())

	// MIMEメッセージを構築
	var buf bytes.Buffer
	mimeWriter := multipart.NewWriter(&buf)

	// MIMEヘッダー
	headers := map[string]string{
		"From":    from,
		"To":      to,
		"Subject": subject,
	}
	for k, v := range headers {
		buf.WriteString(k + ": " + v + "\r\n")
	}
	buf.WriteString("MIME-Version: 1.0\r\n")
	buf.WriteString("Content-Type: multipart/mixed; boundary=" + mimeWriter.Boundary() + "\r\n\r\n")

	// テキストパート
	textPart, _ := mimeWriter.CreatePart(textproto.MIMEHeader{
		"Content-Type": {"text/plain; charset=utf-8"},
	})
	textPart.Write([]byte(bodyText))

	// HTMLパート
	htmlPart, _ := mimeWriter.CreatePart(textproto.MIMEHeader{
		"Content-Type": {"text/html; charset=utf-8"},
	})
	htmlPart.Write([]byte(bodyHTML))

	// 添付ファイル（CSV）
	csvPart, _ := mimeWriter.CreatePart(textproto.MIMEHeader{
		"Content-Type":              {"text/csv; charset=shift_jis"},
		"Content-Disposition":       {"attachment; filename=\"data.csv\""},
		"Content-Transfer-Encoding": {"base64"},
	})
	csvPart.Write([]byte(encodedCSV))

	mimeWriter.Close()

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
