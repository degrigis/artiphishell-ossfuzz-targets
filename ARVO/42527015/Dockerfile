FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y --no-install-recommends     make autoconf libtool pkg-config     libgcrypt-dev
RUN curl -LO http://mirrors.kernel.org/ubuntu/pool/main/a/automake-1.16/automake_1.16.5-1.3_all.deb &&     apt install ./automake_1.16.5-1.3_all.deb
RUN git clone https://gitlab.gnome.org/GNOME/libxml2.git
RUN bash -cx 'pushd /src/libxml2 ; (git reset --hard 855818bd2b816909b82963ae6549db662c4b8080) || (commit=$(git log --before='2023-08-09T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://gitlab.gnome.org/GNOME/libxslt.git
RUN bash -cx 'pushd /src/libxslt ; (git reset --hard cc9627b41d40f543cde1c6224b197584ac97e3ad) || (commit=$(git log --before='2023-08-09T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR libxslt
COPY build.sh $SRC/
