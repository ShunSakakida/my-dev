package main

import (
	"fmt"
	"reflect"
	"strings"
)

// 汎用マッピング関数
func MapStruct(dst interface{}, src interface{}) error {
	dstValue := reflect.ValueOf(dst)
	srcValue := reflect.ValueOf(src)

	// ポインタのチェック
	if dstValue.Kind() != reflect.Ptr || srcValue.Kind() != reflect.Ptr {
		return fmt.Errorf("dst and src must be pointers to structs")
	}

	dstValue = dstValue.Elem()
	srcValue = srcValue.Elem()

	// 構造体のチェック
	if dstValue.Kind() != reflect.Struct || srcValue.Kind() != reflect.Struct {
		return fmt.Errorf("dst and src must be structs")
	}

	// src のフィールドをループ
	for i := 0; i < srcValue.NumField(); i++ {
		srcField := srcValue.Type().Field(i)
		srcFieldValue := srcValue.Field(i)

		// dst のフィールドを探す（大文字・小文字は無視）
		for j := 0; j < dstValue.NumField(); j++ {
			dstField := dstValue.Type().Field(j)
			if strings.EqualFold(srcField.Name, dstField.Name) && dstField.Type == srcField.Type {
				dstValue.Field(j).Set(srcFieldValue)
				break
			}
		}
	}

	return nil
}

// キャメルケース構造体
type Entity struct {
	firstName string
	lastName  string
	age       int
}

// パスカルケース構造体
type Params struct {
	FirstName string
	LastName  string
	Age       int
}

func main() {
	params := &Params{
		FirstName: "John",
		LastName:  "Doe",
		Age:       30,
	}

	entity := &Entity{}

	// マッピング実行
	err := MapStruct(entity, params)
	if err != nil {
		fmt.Println("Error:", err)
	} else {
		fmt.Printf("Mapped Entity: %+v\n", entity)
	}
}
