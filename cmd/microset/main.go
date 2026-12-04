package main

import (
	"log"
	"net/http"

	"github.com/pyfork/microset/internal/server"
)

func main() {
	log.Fatal(http.ListenAndServe(":8080", server.New()))
}
