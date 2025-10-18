FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update
RUN apt-get install -y pkg-config wget
RUN git clone https://github.com/radareorg/radare2 radare2
RUN bash -cx 'pushd /src/radare2 ; (git reset --hard 1ae0100bd4f683f82dd4129a5d796f53fc45a7aa) || (commit=$(git log --before='2023-12-01T06:20:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/radareorg/radare2-fuzz radare2-fuzz
RUN bash -cx 'pushd /src/radare2-fuzz ; (git reset --hard b60bd6db686ea3b3d5390cb54df4f3b203bba9dc) || (commit=$(git log --before='2023-12-01T06:20:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR radare2
COPY build.sh $SRC/
COPY *.options $SRC/
