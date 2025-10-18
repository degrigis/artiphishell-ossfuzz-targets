FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y   make flex bison libtool automake autoconf
RUN git clone https://github.com/jqlang/jq
RUN bash -cx 'pushd /src/jq ; (git reset --hard bfb7fd570f521ef832fe1c3bca0e05abd398284c) || (commit=$(git log --before='2023-12-01T06:02:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR $SRC/jq
COPY build.sh *.dict $SRC/
