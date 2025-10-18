CXXFLAGS="${CXXFLAGS} -fno-sanitize=float-divide-by-zero"
mkdir -p build
cd build
cmake -DEXIV2_ENABLE_PNG=ON -DEXIV2_ENABLE_WEBREADY=ON -DEXIV2_ENABLE_CURL=OFF -DEXIV2_ENABLE_BMFF=ON -DEXIV2_TEAM_WARNINGS_AS_ERRORS=ON -DBUILD_SHARED_LIBS=OFF -DCMAKE_CXX_COMPILER="${CXX}" -DCMAKE_CXX_FLAGS="${CXXFLAGS}" -DEXIV2_BUILD_FUZZ_TESTS=ON -DEXIV2_TEAM_OSS_FUZZ=ON -DLIB_FUZZING_ENGINE="${LIB_FUZZING_ENGINE}" -DEXIV2_ENABLE_INIH=OFF ..
make -j $(nproc)
cp ./bin/fuzz-read-print-write $OUT
cp ../fuzz/exiv2.dict $OUT/fuzz-read-print-write.dict
mkdir corpus
for f in $(find ../test/data -type f -size -20k); do
    s=$(sha1sum "$f" | awk '{print $1}')
    cp $f corpus/$s
done
zip -j $OUT/fuzz-read-print-write.zip corpus/*
