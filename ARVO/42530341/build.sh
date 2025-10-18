./autogen.sh
./configure --enable-fuzz-support --enable-never-backslash-C --with-match-limit=1000 --with-match-limit-depth=1000
make -j$(nproc) clean
make -j$(nproc) all
$CXX $CXXFLAGS -o $OUT/pcre2_fuzzer     $LIB_FUZZING_ENGINE .libs/libpcre2-fuzzsupport.a .libs/libpcre2-8.a
cp pcre2_fuzzer.options pcre2_fuzzer.dict $OUT/
