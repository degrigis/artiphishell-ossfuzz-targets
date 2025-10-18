FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN git clone https://github.com/nginx/unit.git
RUN bash -cx 'pushd /src/unit ; (git reset --hard 35a572c2813ed2cae6af2282cb361e901a79934d) || (commit=$(git log --before='2024-06-18T06:17:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN cp $SRC/unit/fuzzing/oss-fuzz.sh $SRC/build.sh
WORKDIR $SRC/unit/
