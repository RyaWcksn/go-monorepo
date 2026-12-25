package main

import (
	"log"
	"net/http"

	"github.com/example/ping-monorepo/pkg/ping"
)

func main() {
	mux := http.NewServeMux()
	mux.HandleFunc("/ping", ping.Handler("ping-b"))

	addr := ":8082"
	log.Printf("ping-b listening on %s", addr)
	if err := http.ListenAndServe(addr, mux); err != nil {
		log.Fatal(err)
	}
}
