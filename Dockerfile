FROM alpine:3.25

LABEL maintainer "Dschinghis Kahn"

COPY --from=nickfedor/watchtower:1.25.0 /watchtower /

HEALTHCHECK CMD pidof watchtower || exit 1

ENTRYPOINT ["/watchtower"]
