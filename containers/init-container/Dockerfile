FROM alpine:latest

RUN apk add --no-cache curl

COPY fetch-kubernetes-page.sh /usr/local/bin/fetch-kubernetes-page.sh
RUN chmod +x /usr/local/bin/fetch-kubernetes-page.sh

ENTRYPOINT ["/usr/local/bin/fetch-kubernetes-page.sh"]
