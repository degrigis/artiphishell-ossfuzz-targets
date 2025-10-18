FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt-get install -y cmake
RUN git clone https://git.osgeo.org/gitea/geos/geos.git || git clone https://github.com/libgeos/geos.git
COPY build.sh $SRC
COPY patch.diff $SRC
WORKDIR $SRC/geos
