FROM golang:1.22-alpine AS builder
WORKDIR /app
RUN go mod init loja-veloz/pedidos
# Código que gera o JSON real de pedidos na tela
RUN echo 'package main; import ("net/http"); func main() { http.HandleFunc("/pedidos", func(w http.ResponseWriter, r *http.Request) { w.Header().Set("Content-Type", "application/json"); w.Write([]byte(`[{"id": 1, "produto": "Notebook Gamer", "status": "Processando"}, {"id": 2, "produto": "Mouse Gamer", "status": "Enviado"}]`)) }); http.ListenAndServe(":3001", nil) }' > main.go
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-w -s" -o main .

FROM gcr.io/distroless/static-debian12:latest
WORKDIR /
COPY --from=builder /app/main /main
USER 65534:65534
ENTRYPOINT ["/main"]