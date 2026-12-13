FROM rust:1.90-slim-bookworm AS build
WORKDIR /app
COPY Cargo.toml Cargo.lock ./
COPY src ./src
RUN cargo build --release --locked

FROM gcr.io/distroless/cc-debian12:nonroot
COPY --from=build /app/target/release/actionci /app
ENV PORT=8000
EXPOSE 8000
USER nonroot
ENTRYPOINT ["/app"]
