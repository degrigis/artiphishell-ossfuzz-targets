FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool-bin
RUN git clone https://github.com/madler/zlib
RUN bash -cx 'pushd /src/zlib ; (git reset --hard ac8f12c97d1afd9bafa9c710f827d40a407d3266) || (commit=$(git log --before='2023-10-24T06:21:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/tbeu/matio.git matio
RUN bash -cx 'pushd /src/matio ; (git reset --hard 77d8c989bc802b81354d86056386a762ef1fcfa1) || (commit=$(git log --before='2023-10-24T06:21:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/HDFGroup/hdf5.git hdf5
RUN bash -cx 'pushd /src/hdf5 ; (git reset --hard 45c1c875716ab27a7d9fe5f99d16e3353e78c466) || (commit=$(git log --before='2023-10-24T06:21:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR matio
COPY build.sh $SRC/
