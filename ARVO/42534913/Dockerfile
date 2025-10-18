FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf autopoint libtool zip
RUN git clone https://github.com/tukaani-project/xz.git
RUN bash -cx 'pushd /src/xz ; (git reset --hard 710a4573ef2cbd19c66318c3b2d1388e418e26c7) || (commit=$(git log --before='2024-04-30T06:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
COPY build.sh $SRC/
WORKDIR xz
