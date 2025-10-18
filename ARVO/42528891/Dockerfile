FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make cmake
RUN apt-get update && apt-get install -y     python-all-dev     python3-all-dev     python3-pip
RUN pip3 install 'pip>=20'
RUN git clone --recursive https://github.com/Mbed-TLS/mbedtls.git mbedtls
RUN bash -cx 'pushd /src/mbedtls ; (git reset --hard 0ddffb6de28659ae4aaef20ad812737cd3e1f20e) || (commit=$(git log --before='2023-09-14T06:24:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN pip3 install -r $SRC/mbedtls/scripts/basic.requirements.txt
RUN git clone https://github.com/google/boringssl.git boringssl
RUN bash -cx 'pushd /src/boringssl ; (git reset --hard ecb7e9ae5cf7e940751f0f68d212fb2b099322ef) || (commit=$(git log --before='2023-09-14T06:24:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/openssl/openssl.git openssl &&     cd openssl &&     git submodule update --init fuzz/corpora
RUN bash -cx 'pushd /src/openssl ; (git reset --hard 8f51b2279eda1e0cffb3400c2e5b5c3771f62ea7) || (commit=$(git log --before='2023-09-14T06:24:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR mbedtls
COPY build.sh $SRC/
