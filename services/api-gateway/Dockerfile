FROM golang:1.22-alpine AS builder
WORKDIR /app
RUN go mod init loja-veloz/gateway
# Código que responde com o texto de funcionamento
RUN echo 'package main; import ("net/http"); func main() { http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) { w.Write([]byte("API Gateway funcionando")) }); http.ListenAndServe(":3000", nil) }' > main.go
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-w -s" -o main .

FROM gcr.io/distroless/static-debian12:latest
WORKDIR /
COPY --from=builder /app/main /main
USER 65534:65534
ENTRYPOINT ["/main"]