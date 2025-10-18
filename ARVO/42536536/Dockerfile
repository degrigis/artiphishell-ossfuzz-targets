FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool cmake nasm
RUN git clone https://github.com/qpdf/qpdf.git qpdf
RUN bash -cx 'pushd /src/qpdf ; (git reset --hard 9ed34aec10d9716c56dd6c6320f06f01cf27fea8) || (commit=$(git log --before='2024-06-23T06:11:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/madler/zlib.git zlib
RUN bash -cx 'pushd /src/zlib ; (git reset --hard 0f51fb4933fc9ce18199cb2554dacea8033e7fd3) || (commit=$(git log --before='2024-06-23T06:11:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/libjpeg-turbo/libjpeg-turbo libjpeg-turbo
RUN bash -cx 'pushd /src/libjpeg-turbo ; (git reset --hard 2c5312fd12f9c36675a330f8ad74f17c00bc409f) || (commit=$(git log --before='2024-06-23T06:11:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR qpdf
COPY build.sh $SRC/
