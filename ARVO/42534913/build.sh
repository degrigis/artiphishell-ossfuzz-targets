
./autogen.sh --no-po4a --no-doxygen
./configure   --enable-static   --disable-debug   --disable-shared   --disable-xz   --disable-xzdec   --disable-lzmadec   --disable-lzmainfo
make clean
make -j$(nproc)
make -C tests/ossfuzz
cp $SRC/xz/tests/ossfuzz/config/*.options $OUT/
cp $SRC/xz/tests/ossfuzz/config/*.dict $OUT/
find $SRC/xz/tests/files -name "*.lzma" -exec zip -ujq $OUT/fuzz_decode_alone_seed_corpus.zip "{}" \;
find $SRC/xz/tests/files -name "*.xz" -exec zip -ujq $OUT/fuzz_decode_stream_seed_corpus.zip "{}" \;
