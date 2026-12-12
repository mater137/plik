FROM rootgg/plik:latest AS src

FROM alpine:3.21
RUN apk add --no-cache ca-certificates && \
    adduser --disabled-password --gecos "" --home "/home/plik" --shell "/bin/false" --uid 1000 plik
COPY --from=src --chown=1000:1000 /home/plik/server /home/plik/server
COPY --from=src --chown=1000:1000 /home/plik/webapp /home/plik/webapp
EXPOSE 8080
USER plik
WORKDIR /home/plik/server
CMD ["./plikd"]
