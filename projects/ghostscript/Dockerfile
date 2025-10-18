# Copyright 2019 Google Inc.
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

# FROM gcr.io/oss-fuzz-base/base-builder
FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt-get update && apt-get install -y autoconf zlibc libtool liblcms2-dev libpng-dev
RUN git clone https://github.com/apple/cups.git cups
RUN bash -cx 'pushd /src/cups ; (git reset --hard 0ad6ac55da2686c6fa24b05bde5e9036fd4db5d1) || (commit=$(git log --before='2021-12-12T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN git clone http://git.savannah.gnu.org/git/freetype/freetype2.git freetype
RUN bash -cx 'pushd /src/freetype ; (git reset --hard 3f83daeecb1a78d851b660eed025eeba362c0e4a) || (commit=$(git log --before='2021-12-12T06:09:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
RUN mkdir -p ghostpdl/fuzz

WORKDIR ghostpdl

COPY gstoraster_fuzzer.cc $SRC/
COPY build.sh $SRC/
