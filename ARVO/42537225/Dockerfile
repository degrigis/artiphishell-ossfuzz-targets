FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update
RUN apt-get install -y build-essential libncursesw5-dev 	libreadline-dev libssl-dev libgdbm-dev 	libc6-dev libsqlite3-dev tk-dev libbz2-dev 	zlib1g-dev libffi-dev
RUN git clone https://github.com/python/cpython.git cpython3
RUN bash -cx 'pushd /src/cpython3 ; (git reset --hard c8d2630995fc234f8276e35643a4a43e62224510) || (commit=$(git log --before='2024-07-19T06:16:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR cpython3
COPY build.sh $SRC/
