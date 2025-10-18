FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y pcscd libccid libpcsclite-dev libssl-dev libreadline-dev autoconf automake build-essential docbook-xsl xsltproc libtool pkg-config zlib1g-dev
RUN git clone https://github.com/OpenSC/OpenSC opensc
RUN bash -cx 'pushd /src/opensc ; (git reset --hard bfe896ae5d6604478d822a83030c165cac5bce9c) || (commit=$(git log --before='2023-12-08T06:14:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR opensc
COPY build.sh $SRC/
ENV OLD_LLVMPASS 1
