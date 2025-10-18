FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool-bin
RUN git clone https://github.com/madler/zlib
RUN bash -cx 'pushd /src/zlib ; (git reset --hard e13289e307524894164d40581f24860f35562485) || (commit=$(git log --before='2023-08-18T06:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/tbeu/matio.git matio
RUN bash -cx 'pushd /src/matio ; (git reset --hard 04d1deab800d962055a1c5509e25ad8dfe05c4f1) || (commit=$(git log --before='2023-08-18T06:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/HDFGroup/hdf5.git hdf5
RUN bash -cx 'pushd /src/hdf5 ; (git reset --hard 83ad24852850ef53ae4ee577fb0feaf55de52195) || (commit=$(git log --before='2023-08-18T06:15:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR matio
COPY build.sh $SRC/
