FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y python3-pip ragel pkg-config &&     pip3 install meson==0.56.0 ninja
RUN git clone https://github.com/harfbuzz/harfbuzz.git
RUN bash -cx 'pushd /src/harfbuzz ; (git reset --hard 56e8a290328c6628a92971c7837f773194e7584f) || (commit=$(git log --before='2023-08-23T06:00:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR harfbuzz
COPY build.sh $SRC/
