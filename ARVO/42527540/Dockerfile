FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y wget cmake
RUN git clone https://github.com/ittiam-systems/libxaac.git
RUN bash -cx 'pushd /src/libxaac ; (git reset --hard 5dafc531ed14bd4814c28c0011e641aa16c82559) || (commit=$(git log --before='2023-08-26T06:10:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
ADD https://storage.googleapis.com/android_media/external/libxaac/fuzzer/xaac_dec_fuzzer_seed_corpus.zip $SRC/
COPY build.sh $SRC/
WORKDIR libxaac
