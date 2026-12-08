# Standalone host build of the huffman_ee module (also builds and runs the
# unit tests, or the demo, without a RIOT tree).
#
#   make            # build and run the 30 unit tests
#   make demo       # build and run the demo on sensor temperature data
#   make clean

CC      ?= cc
CFLAGS  ?= -O2 -g
CFLAGS  += -std=gnu11 -Wall -Wextra
CFLAGS  += -DCONFIG_HUFFMAN_EE_MAX_SYMBOLS=64
CFLAGS  += -DOUTPUT=2

INCLUDES := -Iport -Isys/include -Isys/include/embUnit -Isys -Itests/tests-huffman_ee

MODULE_SRC := $(wildcard sys/huffman_ee/*.c)
EMBUNIT_SRC := $(wildcard sys/embunit/*.c)
COMMON_SRC := $(MODULE_SRC) sys/bitarithm.c

.PHONY: all test demo clean
all: test

test: unit_tests
	./unit_tests

unit_tests: harness/main.c tests/tests-huffman_ee/tests-huffman_ee.c $(COMMON_SRC) $(EMBUNIT_SRC)
	$(CC) $(CFLAGS) $(INCLUDES) -o $@ harness/main.c tests/tests-huffman_ee/tests-huffman_ee.c $(COMMON_SRC) $(EMBUNIT_SRC)

demo: huffman_ee_demo
	./huffman_ee_demo

huffman_ee_demo: examples/huffman_ee_demo.c $(COMMON_SRC)
	$(CC) $(CFLAGS) -DCONFIG_HUFFMAN_EE_MAX_SYMBOLS=32 $(INCLUDES) -o $@ examples/huffman_ee_demo.c $(COMMON_SRC)

clean:
	rm -f unit_tests huffman_ee_demo
