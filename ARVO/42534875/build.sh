./autogen.sh
./configure
make clean
make -j$(nproc)
FUZZ_SRCDIR=harnesses
FUZZ_TARGET=fuzzer
$CC $CFLAGS -o $FUZZ_SRCDIR/fuzzer_syntax.o -I src -c -DSYNTAX_TEST $FUZZ_SRCDIR/base.c
$CXX $CXXFLAGS -o $OUT/$FUZZ_TARGET $FUZZ_SRCDIR/fuzzer_syntax.o $LIB_FUZZING_ENGINE src/.libs/libonig.a
cp $FUZZ_SRCDIR/$FUZZ_TARGET.options $OUT/
cp $FUZZ_SRCDIR/ascii_compatible.dict $OUT/$FUZZ_TARGET.dict
