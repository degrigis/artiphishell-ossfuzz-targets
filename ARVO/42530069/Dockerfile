FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool-bin
RUN git clone https://github.com/madler/zlib
RUN bash -cx 'pushd /src/zlib ; (git reset --hard ac8f12c97d1afd9bafa9c710f827d40a407d3266) || (commit=$(git log --before='2023-10-22T06:00:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/tbeu/matio.git matio
RUN bash -cx 'pushd /src/matio ; (git reset --hard e8c4b1e36e67b37e14d1e1b5d6503053d7fc3196) || (commit=$(git log --before='2023-10-22T06:00:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/HDFGroup/hdf5.git hdf5
RUN bash -cx 'pushd /src/hdf5 ; (git reset --hard b16808d35160fb0d22999447dbf53838d7918a7a) || (commit=$(git log --before='2023-10-22T06:00:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR matio
COPY build.sh $SRC/
