FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y     autoconf     automake     build-essential     cmake     libtool     make     mercurial     pkg-config     yasm
RUN git clone         https://github.com/strukturag/libde265.git     libde265
RUN bash -cx 'pushd /src/libde265 ; (git reset --hard 0b1752abff97cb542941d317a0d18aa50cb199b1) || (commit=$(git log --before='2023-06-03T06:13:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://bitbucket.org/multicoreware/x265_git.git x265
RUN bash -cx 'pushd /src/x265 ; (git reset --hard 42467a41224f0b6d5d73d2ff7f5f213a3a392ea3) || (commit=$(git log --before='2023-06-03T06:13:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone         https://aomedia.googlesource.com/aom     aom
RUN bash -cx 'pushd /src/aom ; (git reset --hard 402e264b94fd74bdf66837da216b6251805b4ae4) || (commit=$(git log --before='2023-06-03T06:13:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone         https://github.com/strukturag/libheif.git     libheif
RUN bash -cx 'pushd /src/libheif ; (git reset --hard fa63922230fedaceea1fc677779d3fe13b954904) || (commit=$(git log --before='2023-06-03T06:13:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR libheif
COPY build.sh $SRC/
ENV OLD_LLVMPASS 1
