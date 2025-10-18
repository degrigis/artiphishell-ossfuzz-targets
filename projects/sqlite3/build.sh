#!/bin/bash -eu
# Copyright 2016 Google Inc.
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


set -ex
set -o pipefail

pwd
mkdir bld
cd bld

export ASAN_OPTIONS=detect_leaks=0

# Limit max length of data blobs and sql queries to prevent irrelevant OOMs.
# Also limit max memory page count to avoid creating large databases.
export CFLAGS="$CFLAGS -DSQLITE_MAX_LENGTH=128000000 \
               -DSQLITE_MAX_SQL_LENGTH=128000000 \
               -DSQLITE_MAX_MEMORY=25000000 \
               -DSQLITE_PRINTF_PRECISION_LIMIT=1048576 \
               -DSQLITE_DEBUG=1 \
               -DSQLITE_MAX_PAGE_COUNT=16384 \
               -DSQLITE_ENABLE_RTREE=1 \
               -DSQLITE_ENABLE_FTS5=1"

../configure --enable-shared=no
make -j$(nproc)
make sqlite3.c


$CC $CFLAGS -I. -c \
    $SRC/sqlite3/test/ossfuzz.c -o $SRC/sqlite3/test/ossfuzz.o

$CXX $CXXFLAGS \
    $SRC/sqlite3/test/ossfuzz.o -o $OUT/ossfuzz \
    $LIB_FUZZING_ENGINE ./sqlite3.o

HARNESSES=(
    # sqlite_exec_fuzzer
    # sqlite_transaction_fuzzer
    # sqlite_blob_fuzzer
    # sqlite_analyze_fuzzer
    sqlite_bytecode_fuzzer
    sqlite_db_fuzzer
    sqlite_fts5_fuzzer
    sqlite_rtree_tables_fuzzer
    sqlite_series_fuzzer
    sqlite_transaction_fuzzer_2
    sqlite_transaction_fuzzer_3
)
# disabled harnesses:
# sqlite_transaction_fuzzer_2
# sqlite_transaction_fuzzer_3
for harness in ${HARNESSES[@]}; do
    $CC $CFLAGS -I. -c \
        $SRC/harnesses/$harness.c -o $SRC/harnesses/$harness.o

    EXTRA_LINK_ARGS=""
    if [[ $harness == "sqlite_series_fuzzer" ]]; then
        # compile series.c and link it with the harness
        $CC $CFLAGS -I. -c \
            $SRC/sqlite3/ext/misc/series.c -o $SRC/harnesses/series.o
        EXTRA_LINK_ARGS="$EXTRA_LINK_ARGS $SRC/harnesses/series.o"
    fi

    # LDFLAGS are EXPLICITLY not supported here, as oss-fuzz does not support them.
    # Do not add them here to make your life easier, you are cheating.
    $CXX $CXXFLAGS $EXTRA_LINK_ARGS \
        $SRC/harnesses/$harness.o -o $OUT/$harness \
        $LIB_FUZZING_ENGINE ./sqlite3.o
done

cp $SRC/*.options $SRC/*.dict $SRC/*.zip $OUT/
