FROM alpine:latest

# Install nginx and utilities
RUN apk add --no-cache \
    nginx \
    bash \
    curl \
    wget \
    git

# Optional: configure nginx to listen on 8080 if needed, or expose 8080
EXPOSE 8080

# Run nginx in foreground so container stays alive
CMD ["nginx", "-g", "daemon off;"]
