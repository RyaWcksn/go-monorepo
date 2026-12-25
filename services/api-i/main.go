package main

import (
	"log"
	"net/http"

	"github.com/example/ping-monorepo/pkg/ping"
)

func main() {
	mux := http.NewServeMux()
	mux.HandleFunc("/ping", ping.Handler("ping-i"))

	addr := ":8089"
	log.Printf("ping-i listening on %s", addr)
	if err := http.ListenAndServe(addr, mux); err != nil {
		log.Fatal(err)
	}
}
