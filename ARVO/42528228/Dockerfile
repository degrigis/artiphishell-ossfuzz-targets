FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y autoconf libtool-bin pkg-config
RUN git clone --recursive https://github.com/lldpd/lldpd.git
RUN bash -cx 'pushd /src/lldpd ; (git reset --hard dc13f3e6328f8a38bba329edb26c54e695cbfa63) || (commit=$(git log --before='2023-06-02T06:20:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
COPY build.sh $SRC/
WORKDIR $SRC/lldpd/
