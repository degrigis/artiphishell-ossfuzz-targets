FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y libpcre3-dev zlib1g-dev cmake libssl-dev libpcre2-dev pkg-config
RUN git clone https://github.com/apache/trafficserver.git
RUN bash -cx 'pushd /src/trafficserver ; (git reset --hard 051929c978f239e9687322ff44689b44be42414c) || (commit=$(git log --before='2024-04-30T06:33:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN cp $SRC/trafficserver/tests/fuzzing/oss-fuzz.sh $SRC/build.sh
WORKDIR $SRC/trafficserver/
