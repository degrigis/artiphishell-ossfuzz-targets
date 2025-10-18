FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y autoconf libtool-bin pkg-config libssl-dev zlib1g-dev
RUN git clone https://github.com/pjsip/pjproject pjsip
RUN bash -cx 'pushd /src/pjsip ; (git reset --hard f38d781a82a2b51b51a9996d4d76bdd8e69304d4) || (commit=$(git log --before='2024-04-30T06:31:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
COPY build.sh $SRC/
WORKDIR $SRC/pjsip/
