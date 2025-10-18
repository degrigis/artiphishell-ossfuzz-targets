echo "    <| ------- |>    "
pwd
echo "    <| ------- |>    "
ls
echo "    <| ------- |>    "
(
  cd tests/fuzz/wasm-mutator-fuzz/
  if [[ "${SANITIZER}" == "address" ]]; then
    cmake -S . -B build -DWAMR_BUILD_SANITIZER=asan      && cmake --build build
  elif [[ "${SANITIZER}" == "memory" ]]; then
    echo "will support msan soon"
    exit 0
  elif [[ "${SANITIZER}" == "undefined" ]]; then
    cmake -S . -B build -DWAMR_BUILD_SANITIZER=ubsan      && cmake --build build
  elif [[ "${SANITIZER}" == "coverage" ]]; then
    echo "will support code coverage soon"
    exit 0
  else
    cmake -S . -B build      && cmake --build build
  fi
  ./smith_wasm.sh 5
  cp ./build/wasm_mutator_fuzz $OUT/
  zip -j $OUT/wasm_mutator_fuzz.zip ./build/CORPUS_DIR/*
)
