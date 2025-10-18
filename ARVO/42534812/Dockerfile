FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN git clone https://github.com/eclipse/mosquitto ${SRC}/mosquitto
RUN bash -cx 'pushd /src/mosquitto ; (git reset --hard ac26467705ddbe06ced0fa07aba91d12fa62d414) || (commit=$(git log --before='2024-04-28T06:28:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN $SRC/mosquitto/fuzzing/scripts/oss-fuzz-dependencies.sh
WORKDIR $SRC/mosquitto
COPY build.sh $SRC/
