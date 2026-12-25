# Onboarding: go-monorepo

## What this is

A Go monorepo of small HTTP services that share code from `pkg/`.

```
go.work              # local workspace file (not committed; see setup)
pkg/ping/            # shared library: JSON /ping handler
services/api-a/      # HTTP service on :8081
services/api-b/      # HTTP service on :8082
services/api-c/ … api-i/  # HTTP services on :8083 … :8089
```

Each folder with a `go.mod` is its own module. Services import the shared
library as `github.com/example/ping-monorepo/pkg/ping`; a `replace` line in
each service's `go.mod` points that at the local `../../pkg/ping`.

## Setup

1. Install Go 1.27.4 or newer: `go version`
2. Clone the repo and enter it.
3. Create your local workspace (lets your editor and `go` see all modules at once):
   ```bash
   go work init && go work use -r .
   ```

## Run and check

```bash
go run ./services/api-a          # then: curl localhost:8081/ping
go run ./services/api-b          # then: curl localhost:8082/ping
# Docker: always build from the repo root
docker build -f services/api-a/Dockerfile -t api-a . && docker run --rm -p 8081:8081 api-a
# build, vet and test every module in the workspace
# (./... does not cross module boundaries, so list the modules from go.work)
go build $(go list -m -f '{{.Dir}}/...')
go vet   $(go list -m -f '{{.Dir}}/...')
go test  $(go list -m -f '{{.Dir}}/...')
```

Before pushing, check that each service also builds on its own, the way CI does:

```bash
cd services/api-a && GOWORK=off go build ./... && cd -
```

## Common tasks

**Add a new service** (example: `api-j` on :8090)
1. `mkdir services/api-j && cd services/api-j`
2. `go mod init github.com/example/ping-monorepo/services/api-j`
3. Copy `services/api-a/main.go` and change the name and port.
4. Copy the `require` and `replace` lines for `pkg/ping` from `services/api-a/go.mod`.
5. From the root: `go work use ./services/api-j`
6. Copy `services/api-a/Dockerfile` and change the service name and port.

**Publish images**: `.github/workflows/services.yml` builds only the services you
changed, one job each. Pull requests build; pushes to `main` also push
`ghcr.io/<owner>/<repo>/<service>` tagged `latest` and the commit SHA. A change in
`pkg/` or `.github/` builds every service.

**Change shared code in `pkg/`**: every service picks it up immediately. Build
all services before pushing, because a change there can break any of them.

**Add a dependency**: run `go get <module>` inside the module that needs it,
then `go mod tidy` in that same module.

## Gotchas

- Run `go` commands from the repo root, or from inside a module folder.
- `go: module ... not found`: you probably have no `go.work`. Redo setup step 3.
- `go.work` and `go.work.sum` are ignored by git on purpose. Don't commit them.

## Who to ask

- Repo owner: _fill in_
- Team channel: _fill in_
