FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN         apt-get update &&         apt-get install -y         make autoconf automake libtool         libstdc++-9-dev         libssl-dev libseccomp-dev pkg-config
RUN git clone https://github.com/stefanberger/libtpms libtpms
RUN bash -cx 'pushd /src/libtpms ; (git reset --hard ee141c60e04a4687900878c50c72712b569aea39) || (commit=$(git log --before='2024-07-16T06:19:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR libtpms
COPY build.sh $SRC/
