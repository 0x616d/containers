FROM docker.io/library/alpine:latest AS base

ARG TARGETOS
ARG TARGETARCH

RUN apk add curl jq

RUN apk add \
    --keys-dir /etc/apk/keys \
    --repository http://dl-cdn.alpinelinux.org/alpine/edge/main \
    --repository http://dl-cdn.alpinelinux.org/alpine/edge/community \
    --root /rootfs \
    --initdb \
    alpine-base tmux curl openssh vis jq python3 py3-yaml git make samurai bubblewrap

RUN set -eux; \
    tag=$(curl -fs "https://api.github.com/repos/chainguard-dev/melange/releases/latest" | jq -r .tag_name); \
    curl -fsL "https://github.com/chainguard-dev/melange/releases/download/${tag}/melange_${tag#v}_${TARGETOS}_${TARGETARCH}.tar.gz" \
    |tar xz --exclude LICENSE --strip-components=1 -C /rootfs/usr/bin

RUN set -eux; \
    tag=$(curl -fs "https://api.github.com/repos/chainguard-dev/apko/releases/latest" | jq -r .tag_name); \
    curl -fsL "https://github.com/chainguard-dev/apko/releases/download/${tag}/apko_${tag#v}_${TARGETOS}_${TARGETARCH}.tar.gz" \
    |tar xz --exclude LICENSE --strip-components=1 -C /rootfs/usr/bin

FROM scratch
COPY --from=base /rootfs /
CMD ["/bin/sh"]
