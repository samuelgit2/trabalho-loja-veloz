package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/pagamentos", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		fmt.Fprint(w, `[{"id_pedido": 1, "status": "Aprovado"}]`)
	})

	fmt.Println("Serviço de Pagamentos rodando na porta 3003...")
	http.ListenAndServe(":3003", nil)
}