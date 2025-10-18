FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool-bin
RUN git clone https://github.com/madler/zlib
RUN bash -cx 'pushd /src/zlib ; (git reset --hard ac8f12c97d1afd9bafa9c710f827d40a407d3266) || (commit=$(git log --before='2023-10-25T06:10:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/tbeu/matio.git matio
RUN bash -cx 'pushd /src/matio ; (git reset --hard 1a2c5ca53c083ac151e74ae289ad27336d625f9c) || (commit=$(git log --before='2023-10-25T06:10:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/HDFGroup/hdf5.git hdf5
RUN bash -cx 'pushd /src/hdf5 ; (git reset --hard 2549afc840468e924cfcb5398cd18cc4e7db4359) || (commit=$(git log --before='2023-10-25T06:10:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR matio
COPY build.sh $SRC/
