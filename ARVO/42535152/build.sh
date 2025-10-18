pushd $SRC/zlib
./configure --static --prefix="$WORK"
make -j$(nproc) all
make install
popd
pushd $SRC/libjpeg-turbo
cmake . -DCMAKE_INSTALL_PREFIX="$WORK" -DENABLE_STATIC=1 -DENABLE_SHARED=0 -DCMAKE_POSITION_INDEPENDENT_CODE=1
make -j$(nproc)
make install
popd
./fuzz/oss-fuzz-build
