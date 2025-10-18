FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN git clone https://github.com/Exiv2/exiv2 exiv2
RUN bash -cx 'pushd /src/exiv2 ; (git reset --hard 93f5acbbff7dacc66cfa02a56957c5746a7c107c) || (commit=$(git log --before='2023-03-06T06:16:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN ./exiv2/ci/install_dependencies.sh
WORKDIR exiv2
COPY build.sh $SRC/
