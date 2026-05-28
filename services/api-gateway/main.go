package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprint(w, "API Gateway Rodando")
	})

	fmt.Println("API Gateway rodando na porta 3000...")
	http.ListenAndServe(":3000", nil)
}