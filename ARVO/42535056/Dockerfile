FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y cmake
RUN git clone https://github.com/ninja-build/ninja
RUN bash -cx 'pushd /src/ninja ; (git reset --hard 4ef30b110a528d47b2d7008b79c6e9d4ef48b25d) || (commit=$(git log --before='2024-04-30T06:31:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR ninja
RUN mv $SRC/ninja/misc/oss-fuzz/build.sh $SRC/
RUN mv $SRC/ninja/misc/oss-fuzz/sample_ninja_build $SRC/
