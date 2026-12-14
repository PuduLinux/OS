FROM quay.io/fedora/fedora-bootc:45

RUN dnf -y install \
            fastfetch \
    && dnf clean all

RUN bootc container lint
