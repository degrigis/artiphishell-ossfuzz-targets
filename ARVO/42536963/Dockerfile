FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
ARG TARGETPLATFORM
RUN apt-get update &&     case "$TARGETPLATFORM" in         'linux/arm64') EXTRA_PACKAGES='' ;;         *)             EXTRA_PACKAGES='zlib1g-dev:i386 liblzma-dev:i386' ;;     esac &&     apt-get install -y --no-install-recommends         make autoconf libtool pkg-config         zlib1g-dev liblzma-dev         $EXTRA_PACKAGES
RUN curl -LO http://mirrors.kernel.org/ubuntu/pool/main/a/automake-1.16/automake_1.16.5-1.3_all.deb &&     apt install ./automake_1.16.5-1.3_all.deb
RUN git clone https://gitlab.gnome.org/GNOME/libxml2.git
RUN bash -cx 'pushd /src/libxml2 ; (git reset --hard f48eefe3d0b5d82d46576f45a72b420568f5bc97) || (commit=$(git log --before='2024-07-10T06:07:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR libxml2
COPY build.sh $SRC/
