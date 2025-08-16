package main

import (
    "database/sql"
    "fmt"
    "log"
    "net/http"
    "os"

    _ "github.com/lib/pq"

    "mi-backend/handlers"
)

func main() {
    dbHost := os.Getenv("DB_HOST")
    dbPort := os.Getenv("DB_PORT")
    dbUser := os.Getenv("DB_USER")
    dbPassword := os.Getenv("DB_PASSWORD")
    dbName := os.Getenv("DB_NAME")

    dsn := fmt.Sprintf("host=%s port=%s user=%s password=%s dbname=%s sslmode=disable",
        dbHost, dbPort, dbUser, dbPassword, dbName)

    db, err := sql.Open("postgres", dsn)
    if err != nil {
        log.Fatal("❌ Error conectando a la base de datos:", err)
    }
    defer db.Close()

    if err := db.Ping(); err != nil {
        log.Fatal("❌ No se pudo hacer ping a la base de datos:", err)
    }
    log.Println("✅ Conexión a PostgreSQL exitosa")

    http.HandleFunc("/cities", handlers.GetCities(db))
    http.HandleFunc("/matches", handlers.GetMatches(db))

    log.Println("🚀 Servidor escuchando en :8080")
    log.Fatal(http.ListenAndServe(":8080", nil))
}
