package main

import (
	"fmt"
	"reflect"
)

// ベースタイプ
type BaseType interface {
	String() string
}

// ベースタイプを実装したベース構造体
type BaseStruct struct {
	Name string
}

func (bs BaseStruct) String() string {
	return bs.Name
}

// エクス構造体
type ExtendStruct struct {
	BaseStruct
	ExName string
}

func main() {
	var s BaseType // ベースタイプ
	// エイス構造体はベースタイプとして扱える
	s = ExtendStruct{
		BaseStruct: BaseStruct{
			Name: "name",
		},
		ExName: "ex-name",
	}

	fmt.Println(s)
	fmt.Println(reflect.TypeOf(s))
}
