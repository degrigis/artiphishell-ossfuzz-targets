FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y nasm libass-dev libass-dev:i386 && pip3 install meson ninja
RUN git clone https://github.com/mpv-player/mpv mpv
RUN bash -cx 'pushd /src/mpv ; (git reset --hard 0cfd52074b50df623f9fa9fd9ad0ba4657311398) || (commit=$(git log --before='2024-05-08T06:33:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/FFmpeg/FFmpeg ffmpeg
RUN bash -cx 'pushd /src/ffmpeg ; (git reset --hard 4e069ba80abe81ed64b20125232ca5be3fdf6ceb) || (commit=$(git log --before='2024-05-08T06:33:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone --recursive https://github.com/haasn/libplacebo libplacebo
RUN bash -cx 'pushd /src/libplacebo ; (git reset --hard 47ea18ef47875aafe611d47e07a6314ccc92a916) || (commit=$(git log --before='2024-05-08T06:33:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR mpv
COPY build.sh $SRC/
