FROM golang:1.22-alpine AS builder
WORKDIR /app
RUN go mod init loja-veloz/estoque
# Código que gera o JSON real do estoque na tela
RUN echo 'package main; import ("net/http"); func main() { http.HandleFunc("/estoque", func(w http.ResponseWriter, r *http.Request) { w.Header().Set("Content-Type", "application/json"); w.Write([]byte(`[{"produto": "Notebook Gamer", "quantidade": 15}, {"produto": "Mouse Gamer", "quantidade": 40}]`)) }); http.ListenAndServe(":3002", nil) }' > main.go
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-w -s" -o main .

FROM gcr.io/distroless/static-debian12:latest
WORKDIR /
COPY --from=builder /app/main /main
USER 65534:65534
ENTRYPOINT ["/main"]