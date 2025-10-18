FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update &&     apt-get install -y make autoconf automake groff libtool pkg-config cmake nasm autopoint
RUN git clone https://github.com/imagemagick/imagemagick
RUN bash -cx 'pushd /src/imagemagick ; (git reset --hard c4b3e141a764ff1f638aa5ac19033dc573451978) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://gitlab.com/libtiff/libtiff
RUN bash -cx 'pushd /src/libtiff ; (git reset --hard 25bad3798ff6d252da651e7fba781a4c06f57d55) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/strukturag/libde265
RUN bash -cx 'pushd /src/libde265 ; (git reset --hard c7c724bfc873a7bebe1855b7a34c1e83337c1ff3) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/strukturag/libheif
RUN bash -cx 'pushd /src/libheif ; (git reset --hard a28d02f225903c78379ae36b131757b4cf9c8b22) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/uclouvain/openjpeg
RUN bash -cx 'pushd /src/openjpeg ; (git reset --hard 0e3b3bd716f2b5178d981b17de9505f94ddfff58) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/webmproject/libwebp
RUN bash -cx 'pushd /src/libwebp ; (git reset --hard 5efd6300dc3c4891a8ac928151c3484f9bc7d8fc) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/madler/zlib
RUN bash -cx 'pushd /src/zlib ; (git reset --hard 9f0f2d4f9f1f28be7e16d8bf3b4e9d4ada70aa9f) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/ebiggers/libdeflate
RUN bash -cx 'pushd /src/libdeflate ; (git reset --hard d4539a6aa7344d708b09d6d7d690973ddc5d3ad9) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/libjpeg-turbo/libjpeg-turbo
RUN bash -cx 'pushd /src/libjpeg-turbo ; (git reset --hard 289df647c0f208dad7db63f24830361257812b1b) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/xz-mirror/xz
RUN bash -cx 'pushd /src/xz ; (git reset --hard 74c3449d8b816a724b12ebce7417e00fb597309a) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/libraw/libraw
RUN bash -cx 'pushd /src/libraw ; (git reset --hard a4c9b1981ee4ac2a144e7a290988428cc5bb7e85) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/pnggroup/libpng
RUN bash -cx 'pushd /src/libpng ; (git reset --hard ba980b8f0cfbc270ba1c4a663455e2fe8bad91d2) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/mm2/Little-CMS
RUN bash -cx 'pushd /src/Little-CMS ; (git reset --hard c2a54017d73080f97c5cd34a78ff2fb51564aade) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/freetype/freetype
RUN bash -cx 'pushd /src/freetype ; (git reset --hard 57617782464411201ce7bbc93b086c1b4d7d84a5) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://gitlab.com/federicomenaquintero/bzip2.git
RUN bash -cx 'pushd /src/bzip2 ; (git reset --hard bf905ea2251191ff9911ae7ec0cfc35d41f9f7f6) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone --recursive https://github.com/libjxl/libjxl
RUN bash -cx 'pushd /src/libjxl ; (git reset --hard d6c8d5da07d3a229a6b264286e94b7b1d351f34c) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://www.cl.cam.ac.uk/~mgk25/git/jbigkit # does not support shallow
RUN bash -cx 'pushd /src/jbigkit ; (git reset --hard 7d3c1bea895d910907e2501fe9165e353eceabae) || (commit=$(git log --before='2024-01-25T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
ADD https://lcamtuf.coredump.cx/afl/demo/afl_testcases.tgz afl_testcases.tgz
WORKDIR imagemagick
COPY build.sh $SRC/
