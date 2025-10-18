#!/bin/bash -eu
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

set -x
set -e
set -o pipefail

echo "$LIB_FUZZING_ENGINE"

# set parallel value
: "${NPROC_VAL:=$(nproc)}"

make -C "${SRC}/harnesses" -j${NPROC_VAL} \
    || { echo "Failed to build harness" >&2; exit 1; }

# Copy the built harness to output directory
cp -f ${SRC}/harnesses/filein_harness ${OUT} \
    || { echo "Failed to copy built harness" >&2; exit 1; }
