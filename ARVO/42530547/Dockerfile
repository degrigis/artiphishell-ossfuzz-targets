FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y pcscd libccid libpcsclite-dev libssl-dev libreadline-dev autoconf automake build-essential docbook-xsl xsltproc libtool pkg-config zlib1g-dev
RUN git clone https://github.com/OpenSC/OpenSC opensc
RUN bash -cx 'pushd /src/opensc ; (git reset --hard dfeeac68f9cc3b26fe434ef7cfe046905a54b1d5) || (commit=$(git log --before='2023-09-12T06:23:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR opensc
COPY build.sh $SRC/
ENV OLD_LLVMPASS 1
