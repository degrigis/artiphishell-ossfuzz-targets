FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y python3-pip &&     pip3 install meson==0.55.2 ninja
RUN git clone https://github.com/khaledhosny/ots.git
RUN bash -cx 'pushd /src/ots ; (git reset --hard d51fceea592507b78cf6c5fd90ba9ef6b969ffd1) || (commit=$(git log --before='2024-04-30T06:08:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR ots
COPY build.sh ots-fuzzer.* $SRC/
