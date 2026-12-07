# syntax=docker/dockerfile:1
FROM golang:1.23-alpine AS builder

WORKDIR /src
COPY go.mod ./
COPY cmd ./cmd

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -trimpath -ldflags="-s -w" -o /out/ingot-ref ./cmd/ingot-ref

FROM scratch

COPY --from=builder /out/ingot-ref /ingot-ref

USER 65532:65532
EXPOSE 8080
ENTRYPOINT ["/ingot-ref"]
