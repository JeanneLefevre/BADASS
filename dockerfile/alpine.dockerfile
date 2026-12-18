FROM alpine:latest

RUN apk add --no-cache busybox iproute2 iputils

CMD ["tail", "-f", "/dev/null"]
