FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool cmake nasm
RUN git clone https://github.com/qpdf/qpdf.git qpdf
RUN bash -cx 'pushd /src/qpdf ; (git reset --hard 452e1f5c20ec6adf62cd296cb9dddacbc06e6ffa) || (commit=$(git log --before='2024-01-09T06:25:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/madler/zlib.git zlib
RUN bash -cx 'pushd /src/zlib ; (git reset --hard 643e17b7498d12ab8d15565662880579692f769d) || (commit=$(git log --before='2024-01-09T06:25:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/libjpeg-turbo/libjpeg-turbo libjpeg-turbo
RUN bash -cx 'pushd /src/libjpeg-turbo ; (git reset --hard be96fa0a403e5d084719757f7b8241d20393246d) || (commit=$(git log --before='2024-01-09T06:25:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR qpdf
COPY build.sh $SRC/
ENV OLD_LLVMPASS 1
