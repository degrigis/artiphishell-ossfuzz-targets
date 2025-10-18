FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN git clone https://github.com/Exiv2/exiv2 exiv2
RUN bash -cx 'pushd /src/exiv2 ; (git reset --hard 0c093e91fe6a12853ba4b93ab1e41fe056d13966) || (commit=$(git log --before='2023-05-12T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN ./exiv2/ci/install_dependencies.sh
WORKDIR exiv2
COPY build.sh $SRC/
