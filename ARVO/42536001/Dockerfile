FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool   pkg-config cmake nasm autopoint gettext python3 libqb-dev libbz2-dev   pkg-config libglib2.0-dev corosync libgnutls28-dev   libcfg-dev libcpg-dev libcmap-dev libquorum-dev
RUN wget https://github.com/unicode-org/icu/releases/download/release-66-1/icu4c-66_1-src.tgz && tar xzvf icu4c-66_1-src.tgz
RUN cd $SRC/icu/source &&    ./configure --disable-shared --enable-static --disable-layoutex   --disable-tests --disable-samples --with-data-packaging=static &&   make install -j4
RUN curl -LO http://mirrors.kernel.org/ubuntu/pool/main/a/automake-1.16/automake_1.16.5-1.3_all.deb &&     apt install ./automake_1.16.5-1.3_all.deb
RUN git clone https://gitlab.gnome.org/GNOME/libxml2.git
RUN bash -cx 'pushd /src/libxml2 ; (git reset --hard a7e26707be674ef60044fe3dddd3c8afcc450136) || (commit=$(git log --before='2024-06-04T06:05:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://gitlab.gnome.org/GNOME/libxslt.git
RUN bash -cx 'pushd /src/libxslt ; (git reset --hard fddd5827170a8bb923fede09d48ce87345e60b19) || (commit=$(git log --before='2024-06-04T06:05:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN cd $SRC/libxml2 &&   ./autogen.sh     --without-legacy     --without-push     --without-python     --without-zlib     --without-lzma     --enable-static &&   make -j$(nproc) all &&   make install
RUN cd $SRC/libxslt &&   cd $SRC/libxslt &&   ./autogen.sh     --with-libxml-src=../libxml2     --without-python     --without-debug     --without-debugger     --without-profiler     --enable-static &&   make -j$(nproc) &&   make install 
RUN git clone https://github.com/ClusterLabs/libqb && cd libqb &&     ./autogen.sh && ./configure && make && make install
RUN bash -cx 'pushd /src/libqb ; (git reset --hard 40542f314ebe7312fa995677ed5c967150dd5d6a) || (commit=$(git log --before='2024-06-04T06:05:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/ClusterLabs/pacemaker
RUN bash -cx 'pushd /src/pacemaker ; (git reset --hard ef05d909890ac064892a798fc32cd9c69e1c5c4a) || (commit=$(git log --before='2024-06-04T06:05:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR pacemaker
COPY build.sh $SRC/
