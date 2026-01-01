FROM alpine:latest

RUN apk add --no-cache curl

COPY random-page-fetcher.sh /usr/local/bin/random-page-fetcher.sh
RUN chmod +x /usr/local/bin/random-page-fetcher.sh

ENTRYPOINT ["/usr/local/bin/random-page-fetcher.sh"]
