FROM ubuntu:26.04

ARG ORCA_VERSION
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
      ca-certificates curl gosu xvfb xauth bash libglib2.0-bin \
    && curl -fSL --retry 3 \
      "https://github.com/stablyai/orca/releases/download/v${ORCA_VERSION}/orca-ide_${ORCA_VERSION}_amd64.deb" \
      -o /tmp/orca-ide.deb \
    && apt-get install -y --no-install-recommends /tmp/orca-ide.deb \
    && rm -f /tmp/orca-ide.deb \
    && rm -rf /var/lib/apt/lists/* \
    && (id -u orca >/dev/null 2>&1 || ((getent group 1000 >/dev/null || groupadd -g 1000 orca) && (id -u 1000 >/dev/null 2>&1 && usermod -l orca -d /home/orca -m "$(id -nu 1000)" || useradd -m -u 1000 -g 1000 -s /bin/bash orca)))

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
