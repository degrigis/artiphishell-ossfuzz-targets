FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y wget cmake
RUN git clone https://github.com/ittiam-systems/libavc.git
RUN bash -cx 'pushd /src/libavc ; (git reset --hard 3a853e8247ce8e50df7e6a129adb29ab50dabb08) || (commit=$(git log --before='2023-03-01T06:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
ADD https://storage.googleapis.com/android_media/external/libavc/fuzzer/avc_dec_fuzzer_seed_corpus.zip $SRC/
COPY build.sh $SRC/
WORKDIR libavc
