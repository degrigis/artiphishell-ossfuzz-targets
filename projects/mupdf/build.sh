export CXXFLAGS="${CXXFLAGS} -g -gdwarf-4 -lssl -lcrypto"
LDFLAGS="$CXXFLAGS" make -j$(nproc) HAVE_GLUT=no build=debug OUT=$WORK
fuzz_target=pdf_fuzzer
$CXX $CXXFLAGS -std=c++11 -Iinclude     $SRC/pdf_fuzzer.cc -o $OUT/$fuzz_target     -lFuzzingEngine $WORK/libmupdf.a $WORK/libmupdfthird.a
mv $SRC/{*.zip,*.dict,*.options} $OUT
if [ ! -f "${OUT}/${fuzz_target}_seed_corpus.zip" ]; then
  echo "missing seed corpus"
  exit 1
fi
if [ ! -f "${OUT}/${fuzz_target}.dict" ]; then
  echo "missing dictionary"
  exit 1
fi
if [ ! -f "${OUT}/${fuzz_target}.options" ]; then
  echo "missing options"
  exit 1
fi
