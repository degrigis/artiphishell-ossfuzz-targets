build=$WORK/build
rm -rf $build
mkdir -p $build
meson -Dfuzzer_ldflags="$(echo $LIB_FUZZING_ENGINE)"       --wrap-mode=forcefallback       $build    || (cat build/meson-logs/meson-log.txt && false)
ninja -v -j$(nproc) -C $build ots-fuzzer
mv $build/ots-fuzzer $OUT/
cp $SRC/ots-fuzzer.options $OUT/
zip -j -r $OUT/ots-fuzzer_seed_corpus.zip $SRC/ots/tests/fonts
