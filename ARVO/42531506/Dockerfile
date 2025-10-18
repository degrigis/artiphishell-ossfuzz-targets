FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make
RUN git clone https://github.com/bellard/quickjs quickjs
RUN bash -cx 'pushd /src/quickjs ; (git reset --hard 9b587c461b06af06e78070b86d9b99da7d863065) || (commit=$(git log --before='2023-12-27T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR $SRC/quickjs
COPY build.sh $SRC/
COPY fuzz*.c $SRC/
