package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/pedidos", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		fmt.Fprint(w, `[{"id": 1, "produto": "Notebook Gamer", "status": "Processando"}]`)
	})

	fmt.Println("Serviço de Pedidos rodando na porta 3001...")
	http.ListenAndServe(":3001", nil)
}