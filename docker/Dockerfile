FROM ubuntu:22.04
RUN apt-get update && apt-get install -y curl jq prometheus bash
COPY bin/ /usr/local/bin/
COPY config/prom.yml /etc/prometheus/prom.yml
EXPOSE 9199 9091
ENTRYPOINT ["/usr/local/bin/bizctl", "strict"]
