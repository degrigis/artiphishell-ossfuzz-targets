FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y cmake libssl-dev libevent-dev
RUN git clone https://github.com/coturn/coturn
RUN bash -cx 'pushd /src/coturn ; (git reset --hard 597b36c5a29e74af58f734f2f1ffd550abc1bfe3) || (commit=$(git log --before='2023-10-05T06:11:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
COPY build.sh $SRC/
WORKDIR $SRC/coturn/
