git apply ../patch.diff
mkdir build
cd build
cmake -DBUILD_SHARED_LIBS=OFF ..
make -j$(nproc)
cp bin/fuzz* $OUT/
