FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
MAINTAINER taking@google.com
RUN apt-get update && apt-get install -y make autoconf automake libtool   pkg-config cmake nasm
RUN git clone https://github.com/DanBloomberg/leptonica.git leptonica
RUN bash -cx 'pushd /src/leptonica ; (git reset --hard f6f7c9c4737e554b724ac8b5091698df67b570cb) || (commit=$(git log --before='2020-05-03T02:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/madler/zlib.git zlib
RUN bash -cx 'pushd /src/zlib ; (git reset --hard cacf7f1d4e3d44d871b605da3b647f07d718623f) || (commit=$(git log --before='2020-05-03T02:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://gitlab.com/libtiff/libtiff libtiff
RUN bash -cx 'pushd /src/libtiff ; (git reset --hard 5fb3593eba4fd4c67239da3df548c284b1ad9cb5) || (commit=$(git log --before='2020-05-03T02:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/glennrp/libpng.git libpng
RUN bash -cx 'pushd /src/libpng ; (git reset --hard 6dd99ca9c85a59cc8848553177b84abea228f82f) || (commit=$(git log --before='2020-05-03T02:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://chromium.googlesource.com/webm/libwebp libwebp
RUN bash -cx 'pushd /src/libwebp ; (git reset --hard b3ff0bdec16d71928c2c15d687419b432be4618c) || (commit=$(git log --before='2020-05-03T02:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://www.cl.cam.ac.uk/~mgk25/git/jbigkit jbigkit
RUN bash -cx 'pushd /src/jbigkit ; (git reset --hard dce101373d87445ed55a385fddad02d8a8751de4) || (commit=$(git log --before='2020-05-03T02:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/libjpeg-turbo/libjpeg-turbo libjpeg-turbo
RUN bash -cx 'pushd /src/libjpeg-turbo ; (git reset --hard a36deef5639b470d1223a5f29bf67c9800f2600e) || (commit=$(git log --before='2020-05-03T02:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/facebook/zstd zstd
RUN bash -cx 'pushd /src/zstd ; (git reset --hard e103d7b4a64c6321bb3ac4df07899ea09c3edbb2) || (commit=$(git log --before='2020-05-03T02:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR leptonica
COPY build.sh $SRC/
