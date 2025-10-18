./autogen.sh
./configure --enable-fuzz-support     --enable-never-backslash-C --with-match-limit=1000 --with-match-limit-depth=1000     --enable-jit     --enable-pcre2-16 --enable-pcre2-32
make -j$(nproc) clean
make -j$(nproc) all
$CXX $CXXFLAGS -o $OUT/pcre2_fuzzer     $LIB_FUZZING_ENGINE .libs/libpcre2-fuzzsupport.a .libs/libpcre2-8.a
$CXX $CXXFLAGS -o $OUT/pcre2_fuzzer_16     $LIB_FUZZING_ENGINE .libs/libpcre2-fuzzsupport-16.a .libs/libpcre2-16.a
$CXX $CXXFLAGS -o $OUT/pcre2_fuzzer_32     $LIB_FUZZING_ENGINE .libs/libpcre2-fuzzsupport-32.a .libs/libpcre2-32.a
for i in $(seq 3 4); do
    ./configure --enable-fuzz-support         --enable-never-backslash-C --with-match-limit=1000 --with-match-limit-depth=1000         --enable-jit         --enable-pcre2-16 --enable-pcre2-32 --with-link-size=${i}
    make -j$(nproc) clean
    make -j$(nproc) all
    $CXX $CXXFLAGS -o $OUT/pcre2_fuzzer_${i}l         $LIB_FUZZING_ENGINE .libs/libpcre2-fuzzsupport.a .libs/libpcre2-8.a
    $CXX $CXXFLAGS -o $OUT/pcre2_fuzzer_16_${i}l         $LIB_FUZZING_ENGINE .libs/libpcre2-fuzzsupport-16.a .libs/libpcre2-16.a
    $CXX $CXXFLAGS -o $OUT/pcre2_fuzzer_32_${i}l         $LIB_FUZZING_ENGINE .libs/libpcre2-fuzzsupport-32.a .libs/libpcre2-32.a
done
for bits in "" "_16" "_32"; do
  cp "pcre2_fuzzer${bits}.dict" "${OUT}/pcre2_fuzzer${bits}.dict"
  for linksize in "" "_3l" "_4l"; do
    cp "pcre2_fuzzer${bits}.options" "${OUT}/pcre2_fuzzer${bits}${linksize}.options"
  done
done
