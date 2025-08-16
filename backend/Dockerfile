FROM golang:1.24

WORKDIR /app

# Instalar air con versión compatible
RUN go install github.com/air-verse/air@latest  # ← Versión actual

COPY go.mod go.sum ./
RUN go mod download

COPY . .

CMD ["air", "-c", ".air.toml"]