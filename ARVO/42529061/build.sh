pushd $SRC/cups
sed -i '2110s/\(\s\)f->value/\1(int)f->value/' cups/ppd-cache.c
LSB_BUILD=y ./configure --prefix="$WORK" --libdir="$OUT" --disable-gnutls    --disable-libusb --with-components=core
make clean
make install-headers install-libs
make -C filter libs install-libs
install -m755 cups-config "$WORK"/cups-config
popd
rm -rf cups/libs || die
rm -rf freetype || die
rm -rf zlib || die
cp -r $SRC/freetype freetype
CUPSCONFIG="$WORK/cups-config"
CUPS_CFLAGS=$($CUPSCONFIG --cflags)
CUPS_LDFLAGS=$($CUPSCONFIG --ldflags)
CUPS_LIBS=$($CUPSCONFIG --image --libs)
export CXXFLAGS="$CXXFLAGS $CUPS_CFLAGS"
CPPFLAGS="${CPPFLAGS:-} $CUPS_CFLAGS -DPACIFY_VALGRIND" ./autogen.sh   CUPSCONFIG=$CUPSCONFIG   --enable-freetype --enable-fontconfig   --enable-cups --with-ijs --with-jbig2dec   --with-drivers=pdfwrite,cups,ljet4,laserjet,pxlmono,pxlcolor,pcl3,uniprint,pgmraw,ps2write,png16m,tiffsep1,faxg3,psdcmyk,eps2write,bmpmono,xpswrite
make -j$(nproc) libgs
fuzzers="gstoraster_fuzzer                         gstoraster_fuzzer_all_colors              gstoraster_ps_fuzzer                      gstoraster_pdf_fuzzer                     gs_device_pdfwrite_fuzzer                 gs_device_pxlmono_fuzzer                  gs_device_pgmraw_fuzzer                   gs_device_ps2write_fuzzer                 gs_device_png16m_fuzzer                   gs_device_psdcmyk_fuzzer                  gs_device_eps2write_fuzzer                gs_device_faxg3_fuzzer                    gs_device_bmpmono_fuzzer                  gs_device_xpswrite_fuzzer                 gs_device_pxlcolor_fuzzer                 gs_device_tiffsep1_fuzzer                 gs_device_pdfwrite_opts_fuzzer"
for fuzzer in $fuzzers; do
  $CXX $CXXFLAGS $CUPS_LDFLAGS -std=c++11 -I. -I$SRC     $SRC/${fuzzer}.cc     -o "$OUT/${fuzzer}"     -Wl,-rpath='$ORIGIN'     $CUPS_LIBS     $LIB_FUZZING_ENGINE bin/gs.a
done
zip -j "$OUT/gstoraster_pdf_fuzzer_seed_corpus.zip" $SRC/pdf_seeds/*
mkdir -p "$WORK/all_color_seeds"
for f in examples/ridt91.eps examples/snowflak.ps $SRC/pdf_seeds/pdf.pdf; do
  printf "\x01" | cat - "$f" > tmp_file.txt
  mv tmp_file.txt $f
  s=$(sha1sum "$f" | awk '{print $1}')
  cp "$f" "$WORK/all_color_seeds/$s"
done
zip -j "$OUT/gstoraster_fuzzer_all_colors_seed_corpus.zip" "$WORK"/all_color_seeds/*
mkdir -p "$WORK/gs_device_pdfwrite_opts_fuzzer_seeds"
for f in examples/ridt91.eps examples/snowflak.ps $SRC/pdf_seeds/pdf.pdf; do
  printf "\x01\x01" | cat - "$f" > tmp_file.txt
  mv tmp_file.txt $f
  s=$(sha1sum "$f" | awk '{print $1}')
  cp "$f" "$WORK/gs_device_pdfwrite_opts_fuzzer_seeds/$s"
done
zip -j "$OUT/gs_device_pdfwrite_opts_fuzzer_seed_corpus.zip" "$WORK"/gs_device_pdfwrite_opts_fuzzer_seeds/*
mkdir -p "$WORK/seeds"
for f in examples/*.{ps,pdf}; do
  s=$(sha1sum "$f" | awk '{print $1}')
  cp "$f" "$WORK/seeds/$s"
done
zip -j "$OUT/gstoraster_fuzzer_seed_corpus.zip" "$WORK"/seeds/*
cp "$OUT/gstoraster_fuzzer_seed_corpus.zip" "$OUT/gs_device_pdfwrite_fuzzer_seed_corpus.zip"
cp "$OUT/gstoraster_fuzzer_seed_corpus.zip" "$OUT/gs_device_pxlmono_fuzzer_seed_corpus.zip"
cp "$OUT/gstoraster_fuzzer_seed_corpus.zip" "$OUT/gs_device_eps2write_fuzzer_seed_corpus.zip"
cp "$OUT/gstoraster_fuzzer_seed_corpus.zip" "$OUT/gs_device_bmpmono_fuzzer_seed_corpus.zip"
cp "$OUT/gstoraster_fuzzer_seed_corpus.zip" "$OUT/gs_device_xpswrite_fuzzer_seed_corpus.zip"
cp "$OUT/gstoraster_fuzzer_seed_corpus.zip" "$OUT/gs_device_pxlcolor_fuzzer_seed_corpus.zip"
cp $SRC/*.options $OUT/
fuzzers_with_dict="gstoraster_fuzzer           gstoraster_fuzzer_all_colors          gstoraster_pdf_fuzzer                 gs_device_pdfwrite_fuzzer             gs_device_faxg3_fuzzer                gs_device_bmpmono_fuzzer              gs_device_xpswrite_fuzzer"
for fuzzer in $fuzzers_with_dict; do
  cp $SRC/dicts/pdf.dict $OUT/${fuzzer}.dict
done
cp $SRC/dicts/ps.dict $OUT/gstoraster_ps_fuzzer.dict
