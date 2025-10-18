FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y ninja-build wget
RUN git clone https://github.com/simdjson/simdjson.git simdjson
RUN bash -cx 'pushd /src/simdjson ; (git reset --hard 799d8e3fc994b3e772ee307c6921e37a087a7178) || (commit=$(git log --before='2024-04-30T06:21:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR simdjson
COPY build.sh $SRC/
