FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update &&     apt-get install -y --no-install-recommends         make autoconf libtool pkg-config         zlib1g-dev zlib1g-dev:i386 liblzma-dev liblzma-dev:i386
RUN curl -LO http://mirrors.kernel.org/ubuntu/pool/main/a/automake-1.16/automake_1.16.5-1.3_all.deb &&     apt install ./automake_1.16.5-1.3_all.deb
RUN git clone https://gitlab.gnome.org/GNOME/libxml2.git
RUN bash -cx 'pushd /src/libxml2 ; (git reset --hard b76d81dab3869f16a5c3506d9902526dff583b3e) || (commit=$(git log --before='2023-10-07T06:30:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR libxml2
COPY build.sh $SRC/
