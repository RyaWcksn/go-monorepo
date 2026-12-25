# Build from the repo root, because pkg/ping is outside this folder:
#   docker build -f services/api-g/Dockerfile -t api-g .
FROM golang:1.27.4-alpine AS build
WORKDIR /src
COPY pkg/ping pkg/ping
COPY services/api-g services/api-g
WORKDIR /src/services/api-g
RUN CGO_ENABLED=0 go build -o /app .

FROM scratch
COPY --from=build /app /app
USER 65532:65532
EXPOSE 8087
ENTRYPOINT ["/app"]
