package main

import (
	"context"
	"fmt"
	"os"

	"github.com/aws/aws-sdk-go-v2/aws"
	"github.com/aws/aws-sdk-go-v2/config"
	"github.com/aws/aws-sdk-go-v2/service/s3"
)

func main() {
	// AWS Configをロード
	cfg, err := config.LoadDefaultConfig(context.TODO())
	if err != nil {
		fmt.Println("Failed to load config:", err)
		return
	}

	// S3クライアントを作成
	client := s3.NewFromConfig(cfg)

	// アップロードするファイル
	filePath := "example.txt"
	file, err := os.Open(filePath)
	if err != nil {
		fmt.Println("Failed to open file:", err)
		return
	}
	defer func(file *os.File) {
		err := file.Close()
		if err != nil {

		}
	}(file)

	// S3にアップロード
	bucketName := "your-bucket-name"
	objectKey := "uploads/example.txt"

	_, err = client.PutObject(context.TODO(), &s3.PutObjectInput{
		Bucket: aws.String(bucketName),
		Key:    aws.String(objectKey),
		Body:   file,
	})
	if err != nil {
		fmt.Println("Failed to upload file:", err)
		return
	}

	fmt.Println("File uploaded successfully to S3!")
}
