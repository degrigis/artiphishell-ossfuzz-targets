FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool subversion
RUN git clone https://github.com/PCRE2Project/pcre2 pcre2
RUN bash -cx 'pushd /src/pcre2 ; (git reset --hard 6e5283c8499ecc3619722ab1effe7acac2bd7558) || (commit=$(git log --before='2024-03-09T06:28:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR pcre2
COPY build.sh $SRC/
