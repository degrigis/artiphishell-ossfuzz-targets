FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool
RUN git clone https://github.com/kkos/oniguruma.git oniguruma
RUN bash -cx 'pushd /src/oniguruma ; (git reset --hard 2d08822f07847039b696ec4fb3d594e4c7b20847) || (commit=$(git log --before='2024-04-30T06:14:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR oniguruma
COPY build.sh $SRC/
COPY fuzzer.options $SRC/oniguruma/harnesses
