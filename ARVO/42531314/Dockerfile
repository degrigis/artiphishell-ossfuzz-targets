FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN git clone https://github.com/libssh2/libssh2.git /src/libssh2
RUN bash -cx 'pushd /src/libssh2 ; (git reset --hard b7050d9e0a6e33642ce83b53ecd408bdee4cc521) || (commit=$(git log --before='2023-12-20T06:27:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR $SRC/libssh2
COPY build.sh $SRC/
