FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update &&     apt-get install -y autoconf automake libtool bison re2c pkg-config
RUN git clone https://github.com/php/php-src.git php-src
RUN bash -cx 'pushd /src/php-src ; (git reset --hard b7d90f09d4a1688f2692f2fa9067d0a07f78cc7d) || (commit=$(git log --before='2021-10-16T06:00:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR php-src
COPY build.sh *.options $SRC/
