# Build from the repo root, because pkg/ping is outside this folder:
#   docker build -f services/api-e/Dockerfile -t api-e .
FROM golang:1.27.4-alpine AS build
WORKDIR /src
COPY pkg/ping pkg/ping
COPY services/api-e services/api-e
WORKDIR /src/services/api-e
RUN CGO_ENABLED=0 go build -o /app .

FROM scratch
COPY --from=build /app /app
USER 65532:65532
EXPOSE 8085
ENTRYPOINT ["/app"]
