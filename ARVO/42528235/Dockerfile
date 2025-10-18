FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y cmake ninja-build
RUN git clone --recursive https://github.com/assimp/assimp.git
RUN bash -cx 'pushd /src/assimp ; (git reset --hard 8f61427880c061b5d13f55cedc138220a16f9aa3) || (commit=$(git log --before='2023-06-28T06:22:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR assimp
COPY build.sh $SRC/
