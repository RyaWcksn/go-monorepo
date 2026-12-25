# Build from the repo root, because pkg/ping is outside this folder:
#   docker build -f services/api-d/Dockerfile -t api-d .
FROM golang:1.27.4-alpine AS build
WORKDIR /src
COPY pkg/ping pkg/ping
COPY services/api-d services/api-d
WORKDIR /src/services/api-d
RUN CGO_ENABLED=0 go build -o /app .

FROM scratch
COPY --from=build /app /app
USER 65532:65532
EXPOSE 8084
ENTRYPOINT ["/app"]
