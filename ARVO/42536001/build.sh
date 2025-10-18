
make build -j$(nproc)
for fuzzer in iso8601 cib_file; do
  $CC $CFLAGS $LIB_FUZZING_ENGINE -c ./fuzzers/${fuzzer}_fuzzer.c             -I/usr/local/include/libxml2/ -I./include/crm/common -I./include           -I./include/crm/ -I/usr/include/glib-2.0                                   -I/usr/lib/x86_64-linux-gnu/glib-2.0/include/
  $CXX $CXXFLAGS $LIB_FUZZING_ENGINE ${fuzzer}_fuzzer.o                       -o $OUT/${fuzzer}_fuzzer                                                   -Wl,--start-group ./lib/cib/.libs/libcib.a                                 ./lib/common/.libs/libcrmcommon.a -lbz2                                    -l:libxslt.a -lrt -ldl -lc -l:libuuid.a -l:libicuuc.a -l:libglib-2.0.a     -l:libz.a -l:libxml2.a ./lib/cib/.libs/libcib.a                            ./lib/pengine/.libs/libpe_rules.a ./lib/pengine/.libs/libpe_status.a       -lgnutls    -Wl,--end-group -l:libqb.a
done
