FROM golang:1.22-alpine AS builder
WORKDIR /app
RUN go mod init loja-veloz/pagamentos
# Código que gera o JSON real do status de pagamentos na tela (Porta 3003)
RUN echo 'package main; import ("net/http"); func main() { http.HandleFunc("/pagamentos", func(w http.ResponseWriter, r *http.Request) { w.Header().Set("Content-Type", "application/json"); w.Write([]byte(`[{"id_pedido": 1, "metodo": "Cartao de Credito", "status": "Aprovado"}, {"id_pedido": 2, "metodo": "Pix", "status": "Aprovado"}]`)) }); http.ListenAndServe(":3003", nil) }' > main.go
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-w -s" -o main .

FROM gcr.io/distroless/static-debian12:latest
WORKDIR /
COPY --from=builder /app/main /main
USER 65534:65534
ENTRYPOINT ["/main"]