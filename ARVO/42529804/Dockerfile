FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update &&     apt-get install -y make autoconf automake groff libtool pkg-config cmake nasm autopoint
RUN git clone https://github.com/imagemagick/imagemagick
RUN bash -cx 'pushd /src/imagemagick ; (git reset --hard 1613e5eb55cb81024d98067bd0ec9e5e9c46e25d) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://gitlab.com/libtiff/libtiff
RUN bash -cx 'pushd /src/libtiff ; (git reset --hard 65feafdf647d2cbde5882fa49c600177131e4501) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/strukturag/libde265
RUN bash -cx 'pushd /src/libde265 ; (git reset --hard 7abcfcea727fcef9e08a2cf44ed30472361db409) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/strukturag/libheif
RUN bash -cx 'pushd /src/libheif ; (git reset --hard 8bc6fce34947dfce7a894d19931b0f9b4d7fe30e) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/uclouvain/openjpeg
RUN bash -cx 'pushd /src/openjpeg ; (git reset --hard 6af39314bdb43cb9c7adcdbc7aa9381af42b52ba) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/webmproject/libwebp
RUN bash -cx 'pushd /src/libwebp ; (git reset --hard 24d7f9cb6ef1ef90a04d7b6c15d3477813f75ee0) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/madler/zlib
RUN bash -cx 'pushd /src/zlib ; (git reset --hard ac8f12c97d1afd9bafa9c710f827d40a407d3266) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/libjpeg-turbo/libjpeg-turbo
RUN bash -cx 'pushd /src/libjpeg-turbo ; (git reset --hard ec32420f6b5dfa4e86883d42b209e8371e55aeb5) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/xz-mirror/xz
RUN bash -cx 'pushd /src/xz ; (git reset --hard 74c3449d8b816a724b12ebce7417e00fb597309a) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/libraw/libraw
RUN bash -cx 'pushd /src/libraw ; (git reset --hard 41506ef73e33c5e0c3b94608cce2481d92003d5d) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/pnggroup/libpng
RUN bash -cx 'pushd /src/libpng ; (git reset --hard e755fb79ba945fea8a318dc343e73d22a39e2f4e) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/mm2/Little-CMS
RUN bash -cx 'pushd /src/Little-CMS ; (git reset --hard 5262c5df0adab6ef1eb3f54675fc4dbd2b0883c5) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/freetype/freetype
RUN bash -cx 'pushd /src/freetype ; (git reset --hard 9e86fb806d93240bb7235ce42201616b19ec59f8) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://gitlab.com/federicomenaquintero/bzip2.git
RUN bash -cx 'pushd /src/bzip2 ; (git reset --hard bf905ea2251191ff9911ae7ec0cfc35d41f9f7f6) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone --recursive https://github.com/libjxl/libjxl
RUN bash -cx 'pushd /src/libjxl ; (git reset --hard 7f9e7452a64b12a0ee2c6559b58b2308c3e215d4) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://www.cl.cam.ac.uk/~mgk25/git/jbigkit # does not support shallow
RUN bash -cx 'pushd /src/jbigkit ; (git reset --hard 7d3c1bea895d910907e2501fe9165e353eceabae) || (commit=$(git log --before='2023-11-04T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
ADD https://lcamtuf.coredump.cx/afl/demo/afl_testcases.tgz afl_testcases.tgz
WORKDIR imagemagick
COPY build.sh $SRC/
