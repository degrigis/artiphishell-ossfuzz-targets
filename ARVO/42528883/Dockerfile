FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get -qq update && apt-get install -qq -y cmake make zlib1g-dev
RUN git clone https://github.com/davea42/libdwarf-code $SRC/libdwarf
RUN bash -cx 'pushd /src/libdwarf ; (git reset --hard 7b3fdd228496794c9fc58e049f2e31333a64e80d) || (commit=$(git log --before='2023-09-30T06:01:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://github.com/davea42/libdwarf-binary-samples $SRC/libdwarf-binary-samples
RUN bash -cx 'pushd /src/libdwarf-binary-samples ; (git reset --hard 03523cd57891fa524e74e55b0c3e257888301c30) || (commit=$(git log --before='2023-09-30T06:01:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR libdwarf
COPY build.sh $SRC/
