FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y make autoconf automake libtool
RUN git clone https://github.com/mm2/Little-CMS.git lcms
RUN bash -cx 'pushd /src/lcms ; (git reset --hard d2c7f4360e9a6fdf3a9949bc9a12ab5eeb02b538) || (commit=$(git log --before='2023-11-07T06:26:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN mkdir $SRC/seeds &&     cd seeds &&     cp $SRC/lcms/testbed/bad.icc . &&     cp $SRC/lcms/testbed/toosmall.icc . &&     cp $SRC/lcms/testbed/test1.icc . &&     cp $SRC/lcms/testbed/crayons.icc . &&     cp $SRC/lcms/testbed/ibm-t61.icc . &&     cp $SRC/lcms/testbed/bad_mpe.icc . &&     cp $SRC/lcms/testbed/new.icc . &&     cp $SRC/lcms/testbed/test2.icc . &&     cp $SRC/lcms/testbed/test3.icc . &&     cp $SRC/lcms/testbed/test4.icc . &&     cp $SRC/lcms/testbed/test5.icc . &&     cp $SRC/lcms/testbed/TestCLT.icc . &&     zip -rj $SRC/seed_corpus.zip $SRC/seeds/*
WORKDIR lcms
COPY build.sh *.c *.options *.dict $SRC/
