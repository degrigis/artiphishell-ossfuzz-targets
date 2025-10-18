FROM ghcr.io/aixcc-finals/base-builder:v1.2.1
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update &&     apt-get install -y autoconf automake libtool bison re2c pkg-config
RUN git clone https://github.com/php/php-src.git php-src
RUN bash -cx 'pushd /src/php-src ; (git reset --hard e58af7c16039c9ae79ab1bdd1f5d42027d26e19b) || (commit=$(git log --before='2023-10-24T06:08:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR php-src
COPY build.sh $SRC/
