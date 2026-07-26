# TODO: Version pin this when in production
FROM golang:latest AS build

WORKDIR /app

COPY *.go ./

RUN CGO_ENABLED=0 go build -o /sport-app

# NOTE: Run tests in container environment
FROM build as test
RUN echo "=== Running tests ===" && \
    go test ./

# NOTE: Production build
# TODO: Version pin this when in production
FROM gcr.io/distroless/static-debian12 as prod

WORKDIR /

COPY --from=build /sport-app /sport-app

EXPOSE 8080

USER nonroot:nonroot

ENTRYPOINT ["/sport-app"]
