FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN git clone https://github.com/libical/libical.git
RUN bash -cx 'pushd /src/libical ; (git reset --hard 2026582a94915dc3988b40ab222a4d975fd0f10c) || (commit=$(git log --before='2024-06-10T06:18:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
COPY build.sh $SRC
COPY *.cc $SRC/
WORKDIR libical
