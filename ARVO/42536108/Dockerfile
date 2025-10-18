FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update &&     apt-get install -y cmake
RUN git clone https://github.com/richgel999/miniz.git
RUN bash -cx 'pushd /src/miniz ; (git reset --hard 3c46a051414a4221247f85e16712d123d0ad4983) || (commit=$(git log --before='2024-06-10T06:21:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR miniz
COPY build.sh $SRC/
