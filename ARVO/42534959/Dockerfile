FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y wget make unzip git
RUN git clone https://github.com/IUPAC-InChI/InChI inchi
RUN bash -cx 'pushd /src/inchi ; (git reset --hard 923ae24a265e8c4bed2770f1b205cb0ed99ca176) || (commit=$(git log --before='2024-05-01T06:13:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR inchi
COPY build.sh *_fuzzer.c $SRC/
