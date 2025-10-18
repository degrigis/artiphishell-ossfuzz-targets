scripts/config.py full
scripts/config.py set MBEDTLS_PLATFORM_TIME_ALT
scripts/config.py unset MBEDTLS_USE_PSA_CRYPTO
mkdir build
cd build
cmake -DENABLE_TESTING=OFF ..
make -j$(nproc) all
cp programs/fuzz/fuzz_* $OUT/
cd ..
cd programs
cp -r ../../openssl/fuzz/corpora/crl fuzz/corpuses/
cp -r ../../openssl/fuzz/corpora/x509 fuzz/corpuses/
cp -r ../../boringssl/fuzz/privkey_corpus fuzz/corpuses/
cp ../../boringssl/fuzz/cert_corpus/* fuzz/corpuses/x509/
zip -r fuzz/fuzz_x509crl_seed_corpus.zip ../tests/data_files/crl* fuzz/corpuses/crl
zip -r fuzz/fuzz_x509crt_seed_corpus.zip ../tests/data_files/*.crt ../tests/data_files/dir*/*.crt  fuzz/corpuses/x509/
zip -r fuzz/fuzz_x509csr_seed_corpus.zip ../tests/data_files/*.csr ../tests/data_files/*.req.*
zip -r fuzz/fuzz_privkey_seed_corpus.zip ../tests/data_files/*.key ../tests/data_files/*.pem fuzz/corpuses/privkey_corpus
zip -r fuzz/fuzz_pubkey_seed_corpus.zip ../tests/data_files/*.pub ../tests/data_files/*.pubkey
zip -r fuzz/fuzz_dtlsclient_seed_corpus.zip fuzz/corpuses/dtlsclient
zip -r fuzz/fuzz_dtlsserver_seed_corpus.zip fuzz/corpuses/dtlsserver
zip -r fuzz/fuzz_client_seed_corpus.zip fuzz/corpuses/client
zip -r fuzz/fuzz_server_seed_corpus.zip fuzz/corpuses/server
cd fuzz
cp *.options $OUT/
cp fuzz_*_seed_corpus.zip $OUT/
cd ../..
scripts/config.py full
scripts/config.py set MBEDTLS_PLATFORM_TIME_ALT
scripts/config.py set MBEDTLS_USE_PSA_CRYPTO
scripts/config.py set MBEDTLS_ECDH_VARIANT_EVEREST_ENABLED
scripts/config.py set MBEDTLS_RSA_NO_CRT
mkdir build-usepsa
cd build-usepsa
cmake -DENABLE_TESTING=OFF ..
make -j$(nproc) -C programs/fuzz
cd programs/fuzz
for x in fuzz_*; do
  cp $x $OUT/usepsa-$x
  if [ -e $OUT/${x}_seed_corpus.zip ]; then
    ln -s ${x}_seed_corpus.zip $OUT/usepsa-${x}_seed_corpus.zip
  fi
  if [ -e $OUT/${x}.options ]; then
    ln -s ${x}.options $OUT/usepsa-${x}.options
  fi
done
cd ../..
cd ..
