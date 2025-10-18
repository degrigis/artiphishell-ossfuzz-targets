export ASAN_OPTIONS="detect_leaks=0"
export CC CXX CFLAGS CXXFLAGS SRC WORK OUT LIB_FUZZING_ENGINE
ci/build.sh
cp $SRC/mib.dict $OUT/snmp_mib_fuzzer.dict
zip $OUT/snmp_mib_fuzzer_seed_corpus.zip $SRC/net-snmp/mibs/*.txt
