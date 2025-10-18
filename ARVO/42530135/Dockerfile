FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y cmake make ccache python3 libexpat1-dev zlib1g-dev libssh-dev libcurl4-openssl-dev libxml2-utils
RUN git clone https://github.com/Exiv2/exiv2 exiv2
RUN bash -cx 'pushd /src/exiv2 ; (git reset --hard e4adf388aaaccccaf08fc0fc38419a5b0117b299) || (commit=$(git log --before='2022-08-25T06:10:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR exiv2
COPY build.sh $SRC/
