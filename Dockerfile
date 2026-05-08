# Build stage
FROM golang:1.24-alpine AS builder

WORKDIR /app

RUN apk add --no-cache git ca-certificates

COPY ./repo/go.mod ./repo/go.sum ./
RUN go mod download

COPY ./repo ./

RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o core_server example/core_server.go

# Final stage
FROM alpine:latest

WORKDIR /app

RUN apk add --no-cache ca-certificates git

COPY --from=builder /app /app

CMD ["./core_server"]
