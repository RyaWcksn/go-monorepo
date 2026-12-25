# Build from the repo root, because pkg/ping is outside this folder:
#   docker build -f services/api-a/Dockerfile -t api-a .
FROM golang:1.27.4-alpine AS build
WORKDIR /src
COPY pkg/ping pkg/ping
COPY services/api-a services/api-a
WORKDIR /src/services/api-a
RUN CGO_ENABLED=0 go build -o /app .

FROM scratch
COPY --from=build /app /app
USER 65532:65532
EXPOSE 8081
ENTRYPOINT ["/app"]
