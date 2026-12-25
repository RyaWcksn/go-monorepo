# go-monorepo

[![services](https://github.com/RyaWcksn/go-monorepo/actions/workflows/services.yml/badge.svg)](https://github.com/RyaWcksn/go-monorepo/actions/workflows/services.yml)

Small Go HTTP services in one repo. Each service is its own module with its own
Docker image, and they share code from `pkg/`.

| Service | Port |
|---|---|
| `api-a` | 8081 |
| `api-b` | 8082 |
| `api-c` | 8083 |
| `api-d` | 8084 |
| `api-e` | 8085 |
| `api-f` | 8086 |
| `api-g` | 8087 |
| `api-h` | 8088 |
| `api-i` | 8089 |

Every service answers `GET /ping`:

```json
{"service":"ping-a","status":"pong","timestamp":"2026-12-25T11:47:27Z"}
```

## Run

With Docker:

```bash
docker run --rm -p 8081:8081 ghcr.io/ryawcksn/go-monorepo/api-a:latest
curl localhost:8081/ping
```

From source, with Go 1.27.4 or newer:

```bash
go work init && go work use -r .   # once, after cloning
go run ./services/api-a
```

## Images

A push to `main` builds only the services that changed and publishes them to
`ghcr.io/ryawcksn/go-monorepo/<service>`, tagged `latest` and the commit SHA.
A change in `pkg/` or `.github/` rebuilds every service.

## Contributing

See [ONBOARDING.md](ONBOARDING.md) for setup, checks and how to add a service.
