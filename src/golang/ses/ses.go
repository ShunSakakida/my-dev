package main

import (
	"bytes"
	"context"
	"encoding/base64"
	"log"
	"mime/multipart"
	"net/textproto"

	"github.com/aws/aws-sdk-go-v2/config"
	"github.com/aws/aws-sdk-go-v2/service/sesv2"
	"github.com/aws/aws-sdk-go-v2/service/sesv2/types"
	"github.com/xuri/excelize/v2"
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
	// CSVデータ
	csvData := [][]string{
		{"ID", "Name", "Age"},
		{"1", "Tanaka", "30"},
		{"2", "Suzuki", "25"},
		{"3", "Yamada", "35"},
	}
	// CSVデータをExcel形式に変換
	var excelBuffer bytes.Buffer
	f := excelize.NewFile()
	sheetName := "Sheet1"
	f.SetSheetName("Sheet1", sheetName)

	// データをExcelシートに書き込む
	for i, row := range csvData {
		for j, cell := range row {
			cellName, _ := excelize.CoordinatesToCellName(j+1, i+1)
			f.SetCellValue(sheetName, cellName, cell)
		}
	}

	// バッファにExcelファイルを保存
	err = f.Write(&excelBuffer)
	if err != nil {
		log.Fatalf("Failed to write Excel file: %v", err)
	}

	// 添付ファイルをBase64エンコード
	encodedExcel := base64.StdEncoding.EncodeToString(excelBuffer.Bytes())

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

	// 添付ファイル（XLSX）
	excelPart, _ := mimeWriter.CreatePart(textproto.MIMEHeader{
		"Content-Type":              {"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"},
		"Content-Disposition":       {"attachment; filename=\"data.xlsx\""},
		"Content-Transfer-Encoding": {"base64"},
	})
	excelPart.Write([]byte(encodedExcel))

	mimeWriter.Close()

	// SESでメール送信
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
