FROM alpine:latest
RUN apk add --no-cache curl unzip
RUN curl -L -o /usr/bin/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && \
    unzip /usr/bin/xray.zip -d /usr/bin && \
    chmod +x /usr/bin/xray
RUN echo '{"inbounds":[{"port":10000,"protocol":"vless","settings":{"clients":[{"id":"78901234-5678-9012-3456-789012345678"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"/1984"}}}],"outbounds":[{"protocol":"freedom"}]}' > /etc/xray.json
EXPOSE 10000
CMD ["/usr/bin/xray", "-config", "/etc/xray.json"]
