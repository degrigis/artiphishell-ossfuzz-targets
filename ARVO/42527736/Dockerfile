FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update &&     apt-get install -y autoconf automake libtool bison re2c pkg-config
RUN git clone https://github.com/php/php-src.git php-src
RUN bash -cx 'pushd /src/php-src ; (git reset --hard 2f9f2928cee710da9c6887dd326b7ecb21eb4af3) || (commit=$(git log --before='2023-08-29T06:10:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR php-src
COPY build.sh $SRC/
