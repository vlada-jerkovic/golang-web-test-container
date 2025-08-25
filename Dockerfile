# Start from a minimal Go image
FROM golang:1.23-alpine AS builder

# Set working directory
WORKDIR /app

# Copy source
COPY . .

# Build the Go binary
RUN go build -o webapp main.go

# Run in a smaller image
FROM alpine:latest
WORKDIR /app

# Copy binary from builder
COPY --from=builder /app/webapp .

# Expose port 8080
EXPOSE 8080

# Run the binary
CMD ["./webapp"]
