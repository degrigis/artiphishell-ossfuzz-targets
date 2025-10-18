# Copyright 2020 Google Inc.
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
#FROM gcr.io/oss-fuzz-base/base-clang@sha256:2310a8bff38b21009e537a56825d3206cfaac18ba4ccdd23539f5e136ce83148

RUN apt-get update && apt-get install -y \
    libpcre3-dev \
    zlib1g-dev \
    mercurial \
    ninja-build \
    cmake \
    liblzma-dev \
    libz-dev \
    binutils \
    libtool \
    libprotobuf-dev \
    gettext-base \
    libpcre3 \
    libpcre3-dev \
    binutils \
    build-essential \
    pkg-config \
    gcc \
    git \
    libelf-dev \
    make  \
    perl-base \
    rsync \
    libpcre3-dev \
    zlib1g-dev \
    libz-dev \
    libgd3 \
    libgd-dev \
    libgd-perl \
    libssl-dev && ldconfig

RUN git clone --depth 1 https://github.com/google/libprotobuf-mutator.git
RUN git clone --depth 1 https://github.com/google/fuzzer-test-suite
RUN (mkdir LPM && cd LPM && cmake ../libprotobuf-mutator -GNinja -DLIB_PROTO_MUTATOR_DOWNLOAD_PROTOBUF=ON -DLIB_PROTO_MUTATOR_TESTING=OFF -DCMAKE_BUILD_TYPE=Release && ninja)

ENV SRC=/src
WORKDIR $SRC

RUN git clone --depth 1 https://github.com/nginx/nginx-tests.git nginx-unit-tests

RUN mkdir nginx

WORKDIR nginx
COPY default.options $SRC/
COPY harnesses $SRC/harnesses
COPY build.sh $SRC/
COPY run_tests.sh $SRC/
ENV FUZZING_LANGUAGE="c"
ENV SANITIZER="address"
ENV FUZZING_ENGINE="libfuzzer"
