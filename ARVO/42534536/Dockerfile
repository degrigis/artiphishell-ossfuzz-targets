FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y wget make unzip git
RUN git clone https://github.com/IUPAC-InChI/InChI inchi
RUN bash -cx 'pushd /src/inchi ; (git reset --hard bace15fa187e4bcc53d6e46f2bbd376812a737fb) || (commit=$(git log --before='2024-04-17T06:25:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR inchi
COPY build.sh *_fuzzer.c $SRC/
