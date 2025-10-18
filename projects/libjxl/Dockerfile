# Copyright 2021 Google Inc.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
################################################################################
FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt-get update && apt-get install -y cmake ninja-build pkg-config \
  libjpeg-dev

RUN apt-get update && apt-get install -y \
  build-essential \
  cmake \
  git \
  libjpeg-dev \
  libpng-dev \
  libtiff-dev \
  libwebp-dev \
  libgif-dev \
  libz-dev \
  libopenexr-dev \
  libbrotli-dev \
  libgcc-10-dev \
  chrpath patchelf
# RUN apt-get update && apt-get install -y libhwy-dev
RUN git clone https://github.com/libjxl/libjxl.git && cd libjxl && git checkout 9845054a9d104062bb8712f3a04996a415e63774

WORKDIR libjxl

RUN git config --global --add safe.directory $PWD
RUN git config --global --add safe.directory $PWD/testdata
RUN git config --global --add safe.directory $PWD/third_party/brotli
RUN ./deps.sh

RUN ls -al ./ && mkdir -p /libjxl_third_party && rsync -ra third_party /libjxl_third_party

RUN apt-get update && apt-get install pkg-config clang-18 clang++-18 -y

# COPY djxl_main_fuzzer.cc $SRC/djxl_fuzzer.cc

# ADD change.patch .

RUN echo '🚨🚨🚨🚨🚨 WE SUSPECT THERE IS A CLANDESTINE PATCH APPLIED HERE 🚨🚨🚨🚨🚨'
RUN echo '🚨🚨🚨 patch -p1 < art_cheat.patch'


# ENV CC=clang-18
# ENV CXX=clang++-18

# We only need these sub-projects for the fuzzers.
# RUN git -C libjxl submodule update --init --recommend-shallow \
#   third_party/brotli \
#   third_party/highway \
#   third_party/libjpeg-turbo \
#   third_party/skcms
# RUN git clone --depth 1 https://github.com/libjpeg-turbo/seed-corpora

COPY build.sh $SRC/
