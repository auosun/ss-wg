FROM alpine:3.23


RUN apk add --update-cache wireguard-tools openresolv ip6tables \
  && rm -rf /var/cache/apk/*

COPY ./shadowsocks-rust/ssserver /usr/bin/
COPY ./examples/config.json /etc/shadowsocks-rust/
COPY ./docker/docker-entrypoint.sh /usr/bin/

ENTRYPOINT [ "docker-entrypoint.sh" ]

CMD [ "ssserver", "--log-without-time", "-a", "nobody", "-c", "/etc/shadowsocks-rust/config.json" ]