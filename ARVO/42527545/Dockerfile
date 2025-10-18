FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y cmake autoconf flex bison
RUN git clone https://github.com/seladb/PcapPlusPlus PcapPlusPlus
RUN bash -cx 'pushd /src/PcapPlusPlus ; (git reset --hard f4e873e493b87fbc1bbc5f40065a2bbcc2437f35) || (commit=$(git log --before='2023-06-06T06:14:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/the-tcpdump-group/tcpdump.git tcpdump
RUN bash -cx 'pushd /src/tcpdump ; (git reset --hard 10f7dff0c64e8ebb480cf48f5a09871e0d431761) || (commit=$(git log --before='2023-06-06T06:14:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/the-tcpdump-group/libpcap.git libpcap
RUN bash -cx 'pushd /src/libpcap ; (git reset --hard 4823885f09baf68d837f6a7d984ebf058afd3dc5) || (commit=$(git log --before='2023-06-06T06:14:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR PcapPlusPlus
COPY build.sh $SRC
COPY *.options $SRC
