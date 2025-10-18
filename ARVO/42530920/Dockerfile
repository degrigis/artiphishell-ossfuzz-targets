FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y python3-pip ragel pkg-config &&     pip3 install meson==0.56.0 ninja
RUN git clone https://github.com/harfbuzz/harfbuzz.git
RUN bash -cx 'pushd /src/harfbuzz ; (git reset --hard df735213a8be1b74d08ee4a788a311420ab07666) || (commit=$(git log --before='2023-12-07T06:27:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR harfbuzz
COPY build.sh $SRC/
