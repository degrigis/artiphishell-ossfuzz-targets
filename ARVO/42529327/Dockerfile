FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update &&     apt-get install -y make autoconf automake groff libtool pkg-config cmake nasm autopoint
RUN git clone https://github.com/imagemagick/imagemagick
RUN bash -cx 'pushd /src/imagemagick ; (git reset --hard 8d94c782a3be825585995f2036c1555b260a8acc) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://gitlab.com/libtiff/libtiff
RUN bash -cx 'pushd /src/libtiff ; (git reset --hard 3c7e2aff4f9104e0101aaa60f17fc692b6bca976) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/strukturag/libde265
RUN bash -cx 'pushd /src/libde265 ; (git reset --hard 7abcfcea727fcef9e08a2cf44ed30472361db409) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/strukturag/libheif
RUN bash -cx 'pushd /src/libheif ; (git reset --hard 5f12a962f289cba12942287273b87a8f05c93895) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/uclouvain/openjpeg
RUN bash -cx 'pushd /src/openjpeg ; (git reset --hard 6af39314bdb43cb9c7adcdbc7aa9381af42b52ba) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/webmproject/libwebp
RUN bash -cx 'pushd /src/libwebp ; (git reset --hard deadc339d59dfe64a00b51decce2f6d9337ddeec) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/madler/zlib
RUN bash -cx 'pushd /src/zlib ; (git reset --hard ac8f12c97d1afd9bafa9c710f827d40a407d3266) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/libjpeg-turbo/libjpeg-turbo
RUN bash -cx 'pushd /src/libjpeg-turbo ; (git reset --hard ec32420f6b5dfa4e86883d42b209e8371e55aeb5) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/xz-mirror/xz
RUN bash -cx 'pushd /src/xz ; (git reset --hard 74c3449d8b816a724b12ebce7417e00fb597309a) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/libraw/libraw
RUN bash -cx 'pushd /src/libraw ; (git reset --hard 41506ef73e33c5e0c3b94608cce2481d92003d5d) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/pnggroup/libpng
RUN bash -cx 'pushd /src/libpng ; (git reset --hard e755fb79ba945fea8a318dc343e73d22a39e2f4e) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/mm2/Little-CMS
RUN bash -cx 'pushd /src/Little-CMS ; (git reset --hard 32ded9ef13654e1e3b7695ea24073d7c9a2d9e98) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/freetype/freetype
RUN bash -cx 'pushd /src/freetype ; (git reset --hard 4e61303a3b0e6656c38dd9da9f70d18d7e30585b) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://gitlab.com/federicomenaquintero/bzip2.git
RUN bash -cx 'pushd /src/bzip2 ; (git reset --hard bf905ea2251191ff9911ae7ec0cfc35d41f9f7f6) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone --recursive https://github.com/libjxl/libjxl
RUN bash -cx 'pushd /src/libjxl ; (git reset --hard 72994a1158b02bda8fc51bbb91bb891ee4161c75) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://www.cl.cam.ac.uk/~mgk25/git/jbigkit # does not support shallow
RUN bash -cx 'pushd /src/jbigkit ; (git reset --hard 7d3c1bea895d910907e2501fe9165e353eceabae) || (commit=$(git log --before='2023-10-20T06:06:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
ADD https://lcamtuf.coredump.cx/afl/demo/afl_testcases.tgz afl_testcases.tgz
WORKDIR imagemagick
COPY build.sh $SRC/
