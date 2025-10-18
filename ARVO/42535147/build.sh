export CFLAGS="$CFLAGS -DPJMEDIA_HAS_VIDEO=1"
export CXXFLAGS="$CFLAGS"
export LDFLAGS="$CFLAGS"
./configure --disable-ffmpeg --disable-ssl --disable-speex-aec --disable-speex-codec --disable-g7221-codec --disable-gsm-codec --disable-ilbc-codec --disable-resample --disable-libsrtp --disable-libwebrtc --disable-libyuv
make dep
make -j$(nproc) --ignore-errors
make fuzz
pushd tests/fuzz/
FuzzBins=$(find . -name "*.c")
for File in $FuzzBins; do
    FuzzBin=$(basename $File .c)
    cp $FuzzBin $OUT/$FuzzBin
done
popd
pushd tests/fuzz/seed/
FuzzSeed=$(find . -name "*.zip")
for Seed in $FuzzSeed; do
    cp $Seed $OUT/$Seed
done
popd
