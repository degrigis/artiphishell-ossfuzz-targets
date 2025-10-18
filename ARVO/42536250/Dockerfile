FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y wget make unzip git
RUN git clone https://github.com/IUPAC-InChI/InChI inchi
RUN bash -cx 'pushd /src/inchi ; (git reset --hard f97229d023c1f5c8205e6f81611633c7fcb62595) || (commit=$(git log --before='2024-06-09T06:21:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR inchi
COPY build.sh *_fuzzer.c $SRC/
