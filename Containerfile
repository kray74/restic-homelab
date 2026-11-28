FROM ghcr.io/restic/restic:0.20.0
RUN apk add --no-cache sqlite
COPY ./custom-entrypoint.sh /custom-entrypoint.sh
VOLUME /backup
ENTRYPOINT ["/custom-entrypoint.sh"]
