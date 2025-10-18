FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN git clone https://github.com/google/glog
RUN bash -cx 'pushd /src/glog ; (git reset --hard 3411d58669fe07e70335b252299432a00d1e7c6c) || (commit=$(git log --before='2023-10-05T06:11:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
COPY build.sh $SRC/
WORKDIR $SRC/glog
