module api-d

go 1.27.4

require github.com/example/ping-monorepo/pkg/ping v0.0.0

// local copy, so the service builds and tidies without go.work
replace github.com/example/ping-monorepo/pkg/ping => ../../pkg/ping
