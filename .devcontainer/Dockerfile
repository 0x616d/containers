FROM docker.io/library/alpine@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

ARG TARGETOS
ARG TARGETARCH

RUN set -eux; \
    apk add -- tini bash sudo openssh openssh-server-pam curl jq tmux lf htop github-cli vis python3 py3-yaml git make samurai bubblewrap; \
    mkdir -p -- /etc/pam.d; \
    touch -- /etc/pam.d/sshd /etc/pam.d/sshd.pam; \
    sed -i 's/^AllowTcpForwarding no/AllowTcpForwarding yes/' /etc/ssh/sshd_config; \
    echo 'codespace ALL=(ALL:ALL) NOPASSWD: ALL' > /etc/sudoers.d/codespace; \
    chmod 0440 -- /etc/sudoers.d/codespace; \
    adduser -h /home/codespace -s /bin/bash -D -u 1000 -- codespace; \
    mkdir -p -- /home/codespace/.ssh; \
    chmod 700 -- /home/codespace/.ssh; \
    chown -R -- codespace:codespace /home/codespace

RUN set -eux; \
    tag=$(curl -fs "https://api.github.com/repos/chainguard-dev/melange/releases/latest" | jq -r .tag_name); \
    curl -fsL "https://github.com/chainguard-dev/melange/releases/download/${tag}/melange_${tag#v}_${TARGETOS}_${TARGETARCH}.tar.gz" | \
    tar xz --exclude LICENSE --strip-components=1 -C /usr/bin

RUN set -eux; \
    tag=$(curl -fs "https://api.github.com/repos/chainguard-dev/apko/releases/latest" | jq -r .tag_name); \
    curl -fsL "https://github.com/chainguard-dev/apko/releases/download/${tag}/apko_${tag#v}_${TARGETOS}_${TARGETARCH}.tar.gz" | \
    tar xz --exclude LICENSE --strip-components=1 -C /usr/bin

USER codespace

CMD ["/sbin/tini","-s","--","/bin/sleep","infinity"]
