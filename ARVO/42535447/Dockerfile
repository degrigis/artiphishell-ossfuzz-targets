FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y wget cmake
RUN git clone https://github.com/google/libultrahdr.git
RUN bash -cx 'pushd /src/libultrahdr ; (git reset --hard 6b5acee2fb863507515398442dbc9b5fd08eba87) || (commit=$(git log --before='2024-05-11T06:10:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
COPY build.sh $SRC/
WORKDIR libultrahdr
