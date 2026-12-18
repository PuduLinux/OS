FROM scratch AS ctx
COPY build /

FROM quay.io/fedora/fedora-bootc:45

COPY files/ /

RUN --mount=type=bind,from=ctx,src=/,dst=/ctx \
    --mount=type=cache,dst=/var/cache/libdnf5 \
    for s in /ctx/*.sh; do bash -euo pipefail "$s"; done

RUN bootc container lint