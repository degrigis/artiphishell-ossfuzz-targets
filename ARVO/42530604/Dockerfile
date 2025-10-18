FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y   make flex bison libtool automake autoconf
RUN git clone https://github.com/jqlang/jq
RUN bash -cx 'pushd /src/jq ; (git reset --hard d14393f5522531f57b8e3a83c04b7990c64a249e) || (commit=$(git log --before='2023-11-29T06:22:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR $SRC/jq
COPY build.sh $SRC/
