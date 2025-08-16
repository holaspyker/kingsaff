package handlers

import (
    "database/sql"
    "encoding/json"
    "fmt"
    "net/http"
)

type City struct {
    ID     int    `json:"id"`
    Name   string `json:"name"`
    Country string `json:"country"`
}

func GetCities(db *sql.DB) http.HandlerFunc {
    return func(w http.ResponseWriter, r *http.Request) {
        country := r.URL.Query().Get("country")
        if country == "" {
            http.Error(w, "country is required", http.StatusBadRequest)
            return
        }

        fmt.Println("🔍 Buscando ciudades para el país:", country) // Debug

        rows, err := db.Query("SELECT id, name, country FROM cities WHERE country = $1", country)
        if err != nil {
            http.Error(w, err.Error(), http.StatusInternalServerError)
            return
        }
        defer rows.Close()

        var cities []City
        for rows.Next() {
            var c City
            if err := rows.Scan(&c.ID, &c.Name, &c.Country); err != nil {
                http.Error(w, err.Error(), http.StatusInternalServerError)
                return
            }
            cities = append(cities, c)
        }

        w.Header().Set("Content-Type", "application/json")
        json.NewEncoder(w).Encode(cities)
    }
}
