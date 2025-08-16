package handlers

import (
    "database/sql"
    "encoding/json"
    "fmt"
    "net/http"
    //"github.com/oschwald/geoip2-golang"
)

type Match struct {
    ID       int    `json:"id"`
    TeamA    string `json:"team_a"`
    TeamB    string `json:"team_b"`
    Country  string `json:"country"`
}

func GetMatches(db *sql.DB) http.HandlerFunc {
    return func(w http.ResponseWriter, r *http.Request) {
        country := r.URL.Query().Get("country")
        if country == "" {

            
            http.Error(w, "country 125 required", http.StatusBadRequest)
            return
        }

        fmt.Println("⚽ Buscando partidos para el país:", country) // Debug

        rows, err := db.Query("SELECT id, team_a, team_b, country FROM matches WHERE country = $1", country)
        if err != nil {
            http.Error(w, err.Error(), http.StatusInternalServerError)
            return
        }
        defer rows.Close()

        var matches []Match
        for rows.Next() {
            var m Match
            if err := rows.Scan(&m.ID, &m.TeamA, &m.TeamB, &m.Country); err != nil {
                http.Error(w, err.Error(), http.StatusInternalServerError)
                return
            }
            matches = append(matches, m)
        }

        w.Header().Set("Content-Type", "application/json")
        json.NewEncoder(w).Encode(matches)
    }
}
