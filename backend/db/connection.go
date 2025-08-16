package db

import (
    "database/sql"
    "fmt"
    "log"
    _ "github.com/lib/pq"
)

var DB *sql.DB

func Connect(host, user, password, dbname, port string) {

	fmt.Println(host)
	fmt.Println(host)
	fmt.Println(password)
	fmt.Println(dbname)
    psqlInfo := fmt.Sprintf("host=%s port=%s user=%s password=%s dbname=%s sslmode=disable",
        host, port, user, password, dbname)
    var err error
    DB, err = sql.Open("postgres", psqlInfo)
    if err != nil {
        log.Fatal("Error al conectar a la base de datos:", err)
    }

    err = DB.Ping()
    if err != nil {
        log.Fatal("No se pudo hacer ping a la base de datos:", err)
    }

    log.Println("✅ Conexión a PostgreSQL exitosa")

    createTable()
    insertFakeData()
}

func createTable() {
    query := `
    CREATE TABLE IF NOT EXISTS cities (
        id SERIAL PRIMARY KEY,
        name TEXT NOT NULL,
        country TEXT NOT NULL
    );`
    _, err := DB.Exec(query)
    if err != nil {
        log.Fatal("Error creando tabla:", err)
    }
}

func insertFakeData() {
    // Insertar solo si está vacío
    var count int
    err := DB.QueryRow("SELECT COUNT(*) FROM cities").Scan(&count)
    if err != nil {
        log.Fatal(err)
    }
    if count > 0 {
        return
    }

    cities := []struct {
        Name    string
        Country string
    }{
        {"Madrid", "ES"},
        {"Barcelona", "ES"},
        {"Valencia", "ES"},
        {"Paris", "FR"},
        {"Lyon", "FR"},
        {"Marseille", "FR"},
    }

    for _, c := range cities {
        _, err := DB.Exec("INSERT INTO cities (name, country) VALUES ($1, $2)", c.Name, c.Country)
        if err != nil {
            log.Println("Error insertando datos:", err)
        }
    }
    log.Println("✅ Datos fake insertados")
}
