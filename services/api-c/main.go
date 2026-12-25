package main

import (
	"log"
	"net/http"

	"github.com/example/ping-monorepo/pkg/ping"
)

func main() {
	mux := http.NewServeMux()
	mux.HandleFunc("/ping", ping.Handler("ping-c"))

	addr := ":8083"
	log.Printf("ping-c listening on %s", addr)
	if err := http.ListenAndServe(addr, mux); err != nil {
		log.Fatal(err)
	}
}
