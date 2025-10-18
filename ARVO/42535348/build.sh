
if [[ "$ARCHITECTURE" == i386 ]]; then
  export PKG_CONFIG_PATH=/usr/local/lib/i386-linux-gnu/pkgconfig:/usr/lib/i386-linux-gnu/pkgconfig
  LIBDIR='lib/i386-linux-gnu'
  FFMPEG_BUILD_ARGS='--arch="i386" --cpu="i386" --disable-inline-asm'
else
  LIBDIR='lib/x86_64-linux-gnu'
  FFMPEG_BUILD_ARGS=''
fi
pushd $SRC/ffmpeg
./configure --cc=$CC --cxx=$CXX --ld="$CXX $CXXFLAGS"             --disable-shared --enable-gpl --enable-nonfree             --disable-programs --disable-asm --pkg-config-flags="--static"             $FFMPEG_BUILD_ARGS
make -j`nproc`
make install
popd
pushd $SRC/libplacebo
meson setup build -Ddefault_library=static -Dprefer_static=true --libdir $LIBDIR
meson install -C build
popd
pushd $SRC/mpv
sed -i -e "/^\s*flags += \['-fsanitize=address,undefined,fuzzer', '-fno-omit-frame-pointer'\]/d;           s|^\s*link_flags += \['-fsanitize=address,undefined,fuzzer', '-fno-omit-frame-pointer'\]|           link_flags += \['$LIB_FUZZING_ENGINE'\]|" meson.build
meson setup build -Ddefault_library=static -Dprefer_static=true                   -Dfuzzers=true -Dlibmpv=true -Dcplayer=false                   -Dc_link_args="$CXXFLAGS -lc++ -Wl,-rpath,'\$ORIGIN/lib'"                   --libdir $LIBDIR
meson compile -C build
cp ./build/fuzzers/fuzzer_*  $OUT/ || true
mkdir -p $OUT/lib/
cp /usr/$LIBDIR/libgraphite2.so.3 $OUT/lib/
