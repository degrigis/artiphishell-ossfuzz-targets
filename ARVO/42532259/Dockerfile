FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make cmake
RUN git clone https://github.com/simdutf/simdutf simdutf
RUN bash -cx 'pushd /src/simdutf ; (git reset --hard 59b81c798c0c88ca4c573ebde77c3b38eb0352cb) || (commit=$(git log --before='2023-10-27T06:23:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN cp simdutf/fuzz/build.sh $SRC/
WORKDIR simdutf