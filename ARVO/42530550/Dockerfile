FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool   pkg-config cmake zlib1g-dev
RUN git clone https://github.com/HDFGroup/hdf5
RUN bash -cx 'pushd /src/hdf5 ; (git reset --hard 966454aac1231da7209ef81c11055d3312181f99) || (commit=$(git log --before='2023-02-16T06:04:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR hdf5
COPY build.sh *.c $SRC/
