FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make cmake g++
RUN git clone https://github.com/uclouvain/openjpeg openjpeg
RUN bash -cx 'pushd /src/openjpeg ; (git reset --hard 7a361019800f5e3de6be375c204c03d8303fac32) || (commit=$(git log --before='2024-04-30T06:17:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR openjpeg
COPY build.sh $SRC/
