FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y cmake autoconf flex bison
RUN git clone https://github.com/seladb/PcapPlusPlus PcapPlusPlus
RUN bash -cx 'pushd /src/PcapPlusPlus ; (git reset --hard 0c95dfb3557644acc6a10060e48cfae1a61fc2f0) || (commit=$(git log --before='2023-11-12T06:21:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/the-tcpdump-group/tcpdump.git tcpdump
RUN bash -cx 'pushd /src/tcpdump ; (git reset --hard 87c90012f079200b7d49979164e8e9ed89d93d9d) || (commit=$(git log --before='2023-11-12T06:21:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/the-tcpdump-group/libpcap.git libpcap
RUN bash -cx 'pushd /src/libpcap ; (git reset --hard 8b8809e3782cfdf7400d966e36bf6249ea106185) || (commit=$(git log --before='2023-11-12T06:21:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR PcapPlusPlus
COPY build.sh $SRC
