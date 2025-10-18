FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make cmake
RUN git clone https://github.com/simdutf/simdutf simdutf
RUN bash -cx 'pushd /src/simdutf ; (git reset --hard 29e835f7e33d8c7852ba68a26ab84197e1baff0f) || (commit=$(git log --before='2024-08-13T06:25:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR simdutf
COPY build.sh $SRC/
