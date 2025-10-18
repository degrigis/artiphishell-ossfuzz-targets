
mkdir build
cd build
cmake .. -DWITH_FUZZING=ossfuzz -DBUILD_SHARED_LIBS=OFF
make -j$(nproc)
cp fuzz_* $OUT/
