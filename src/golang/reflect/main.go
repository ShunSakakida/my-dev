package main

import (
	"fmt"
	"reflect"
)

func main() {
	f1()
	f2()
	f3()
	f4()
	f5()
}

func f1() {
	var x int = 2
	fmt.Println("type:", reflect.TypeOf(x))
}

func f2() {
	var x int = 42
	value := reflect.ValueOf(x)
	fmt.Println("Value:", value.Int()) // 42
}

type Person struct {
	Name string
	Age  int
}

func f3() {
	p := Person{"Alice", 30}
	value := reflect.ValueOf(p)

	fmt.Println("Name:", value.FieldByName("Name")) // "Alice"
	fmt.Println("Age:", value.FieldByName("Age"))   // 30
}

func f4() {
	x := 42
	value := reflect.ValueOf(&x).Elem()
	value.SetInt(100)
	fmt.Println("Updated Value:", x) // 100
}

type MyString string

const myString1 MyString = "hello1"
const myString2 MyString = "hello2"

type MyStruct[T any, K any] struct {
	id   T
	name K
}

func f5() {
	var m1 string
	m1 = string(myString1)
	fmt.Println(m1)

	//mystr1 := MyStruct[string, MyString]{
	//	id:   "1",
	//	name: myString1,
	//}

}
