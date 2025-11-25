# --- Build stage ---
FROM swift:5.10-jammy AS build

WORKDIR /app

# Speed fix for ipv6
RUN echo 'precedence ::ffff:0:0/96  100' >> /etc/gai.conf

COPY Package.swift Package.resolved ./
RUN swift package resolve

COPY Sources ./Sources
RUN swift build -c release


# --- Runtime stage ---
FROM swift:5.10-jammy-slim

WORKDIR /run

COPY --from=build /app/.build/release/Run .

EXPOSE 8080
CMD ["./Run"]
