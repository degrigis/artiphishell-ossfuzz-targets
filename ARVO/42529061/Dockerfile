FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y autoconf zlibc libtool liblcms2-dev libpng-dev
RUN git clone https://github.com/apple/cups.git cups
RUN bash -cx 'pushd /src/cups ; (git reset --hard 0ad6ac55da2686c6fa24b05bde5e9036fd4db5d1) || (commit=$(git log --before='2023-10-11T06:04:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone https://git.savannah.gnu.org/git/freetype/freetype2.git freetype
RUN bash -cx 'pushd /src/freetype ; (git reset --hard de8b92dd7ec634e9e2b25ef534c54a3537555c11) || (commit=$(git log --before='2023-10-11T06:04:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone git://cgit.ghostscript.com/ghostpdl.git ghostpdl
RUN bash -cx 'pushd /src/ghostpdl ; (git reset --hard 17b42d0bbea26b36d5954dd27325ef5b93caa915) || (commit=$(git log --before='2023-10-11T06:04:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN mkdir ghostpdl/fuzz
COPY pdf_seeds $SRC/pdf_seeds
COPY dicts $SRC/dicts
WORKDIR ghostpdl
COPY *.cc *.options *.h $SRC/
COPY build.sh $SRC/
