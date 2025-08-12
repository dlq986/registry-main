FROM alpine:latest
WORKDIR /app

# Copy the pre-built Linux binary
COPY bin/registry-linux ./registry

# Copy required data files
COPY data/seed.json /app/data/seed.json
COPY internal/docs/swagger.yaml /app/internal/docs/swagger.yaml

# Create a non-privileged user
RUN adduser -D -s /bin/sh appuser
USER appuser

EXPOSE 8080

ENTRYPOINT ["./registry"]
