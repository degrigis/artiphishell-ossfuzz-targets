#!/bin/bash -eu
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

git config --global --add safe.directory $PWD
git config --global --add safe.directory $PWD/testdata
for p in brotli googletest highway lcms libjpeg-turbo libpng sjpeg skcms zlib; do
  git config --global --add safe.directory $PWD/third_party/$p
done
./deps.sh 
# pwd &ls -al ./third_party/ && exit 1

cp tools/djxl_main_fuzzer.cc tools/djxl_fuzzer.cc

build_args=(
  -G Ninja
  -DBUILD_TESTING=OFF
  -DJPEGXL_ENABLE_DEVTOOLS=ON
  -DJPEGXL_ENABLE_FUZZERS=ON
  -DCMAKE_BUILD_TYPE=Release
)

# Build and generate a fuzzer corpus in release mode without instrumentation.
# This is done in a subshell since we change the environment.
(
  unset CFLAGS
  unset CXXFLAGS
  export AFL_NOOPT=1

  rm -rf ${WORK}/libjxl-corpus
  mkdir -p ${WORK}/libjxl-corpus
  cd ${WORK}/libjxl-corpus
  cmake "${build_args[@]}" "${SRC}/libjxl"
  ninja clean
  ninja djxl_fuzzer_corpus

  # Generate fuzzer corpora.
  fuzzers=(
    djxl_fuzzer
  )
  # for fuzzer in "${fuzzers[@]}"; do
  #   mkdir -p "${fuzzer}_corpus"
  #   "tools/${fuzzer}_corpus" -q -r "${fuzzer}_corpus"
  # done

  # Copy the libjpeg-turbo seed corpus files and add 4 random bytes to each.
  # for file in $(find "${SRC}"/seed-corpora/{bugs/decompress,afl-testcases/jpeg*} -type f); do
  #   dst=jpegli_dec_fuzzer_corpus/$(basename "${file}")
  #   cp "${file}" "${dst}"
  #   dd if=/dev/urandom bs=1 count=4 2>/dev/null >> "${dst}"
  # done

  # for fuzzer in "${fuzzers[@]}"; do
  #   zip -q -j "${OUT}/${fuzzer}_seed_corpus.zip" "${fuzzer}_corpus"/*
  # done
)

# Build the fuzzers in release mode but force the inclusion of JXL_DASSERT()
# checks.
export CXXFLAGS="${CXXFLAGS} -DJXL_IS_DEBUG_BUILD=1"

if [ "$SANITIZER" == "undefined" ]; then
  build_args[${#build_args[@]}]="-DCXX_NO_RTTI_SUPPORTED=OFF"
fi

LINK_FLAGS="-fsanitize=fuzzer"
if [ "$SANITIZER" == "address" ]; then
  LINK_FLAGS="${LINK_FLAGS},address"
elif [ "$SANITIZER" == "memory" ]; then
  LINK_FLAGS="${LINK_FLAGS},memory"
elif [ "$SANITIZER" == "undefined" ]; then
  LINK_FLAGS="${LINK_FLAGS},undefined"
fi

rm -rf ${WORK}/libjxl-fuzzer
mkdir -p ${WORK}/libjxl-fuzzer
cd ${WORK}/libjxl-fuzzer
cmake \
  "${build_args[@]}" \
  -DJPEGXL_FUZZER_LINK_FLAGS="${LINK_FLAGS}" \
  "${SRC}/libjxl"

fuzzers=(
  djxl_fuzzer
)

ninja clean
ninja "${fuzzers[@]}"
for fuzzer in "${fuzzers[@]}"; do
  cp tools/${fuzzer} "${OUT}/"
done

mkdir -p "${OUT}/lib"

LIBS=(
  libgif.so
  libgif.so.7
  libgif.so.7.1.0
  libjpeg.so
  libjpeg.so.8
  libjpeg.so.8.2.2
  libpng16.so
  libpng16.so.16
  libpng16.so.16.37.0
)
for f in "${LIBS[@]}"; do
  if [ -f /usr/lib/x86_64-linux-gnu/$f ]; then
    cp /usr/lib/x86_64-linux-gnu/$f "${OUT}/lib/"
  elif [ -f /usr/lib/$f ]; then
    cp /usr/lib/$f "${OUT}/lib/"
  fi
done
for f in /usr/lib/x86_64-linux-gnu/lib*.so.24; do
  if [ -f $f ]; then
    cp $f "${OUT}/lib/"
    cp $f.0.0 "${OUT}/lib/"
  fi
done

# set the rpath to the lib directory
patchelf --set-rpath '$ORIGIN/lib' "${OUT}/djxl_fuzzer"
