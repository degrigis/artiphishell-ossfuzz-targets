CC ?= clang
CFLAGS ?= -w


.PHONY:	file_harness
file_harness:
	$(CC) $(CFLAGS) -D ___TEST___ -o filein_harness filein_harness.c $(LIB_FUZZING_ENGINE)
.PHONY: clean
clean:
	rm filein_harness