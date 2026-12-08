# Energy-aware Huffman coding (standalone)

Reference implementation of the **energy-aware Huffman labeling** method:
keep the Huffman tree and all codeword lengths, but choose the `0`/`1` labels
of the branches so that the transmitted bit stream takes less energy.

The energy model is `E = alpha*N1 + beta*Nt + lambda*Ns`, where `N1` is the
number of `1` bits, `Nt` the transitions inside codewords and `Ns` the
transitions between neighbouring codewords.

This repository contains only the C sources needed to build the module and its
tests on a normal host — no RTOS, no external dependencies:

    sys/huffman_ee/              the module (tree builder, labeling, codec)
    sys/include/huffman_ee/      public API and energy model
    tests/                       30 unit tests
    examples/                    demo on real sensor temperature data
    harness/                     host entry point that runs the test suite
    port/                        minimal stand-in for the RTOS CPU config

The same sources are the upstream contribution to RIOT OS
([PR #23152](https://github.com/RIOT-OS/RIOT/pull/23152)).

## Build and run

    make            # builds and runs the 30 unit tests
    make demo       # builds and runs the demo (sensor temperature data)
    make clean

Expected test result:

    OK (30 tests)

## What is implemented

| Function | Purpose |
|---|---|
| `huffman_ee_build()` | greedy energy-aware labeling |
| `huffman_ee_build_exact()` | exact optimal labeling, O(k) dynamic program |
| `huffman_ee_build_exact_lambda()` | exact labeling including the boundary term `lambda*Ns` |
| `huffman_ee_build_plain()` | plain (canonical) Huffman, for comparison |
| `huffman_ee_encode()` / `huffman_ee_decode()` | bit packing / unpacking |
| `huffman_ee_count()` / `huffman_ee_energy()` | N1, Nt, Ns and the energy value |

No dynamic memory is used: the code table and the scratch are fixed-size
arrays. `CONFIG_HUFFMAN_EE_MAX_SYMBOLS` (default 256) sets the alphabet bound;
the exact builders need about 60 bytes of stack per symbol.

## Demo output (skewed sensor data, alpha=20, beta=1, lambda=1)

    method                    bits     N1     Nt     Ns     energy    saving
    raw (no compression)     25000  14119  12937   2589     297906  +0.00 %
    Huffman, plain           17099   9557   5920   2520     199580  +33.00 %
    Huffman, energy-aware    17099   7542   5920   2520     159280  +46.53 %
    Huffman, exact optimal   17099   7542   5920   2520     159280  +46.53 %

The two Huffman rows have **identical size** (17099 bits); relabeling alone
lowers the energy by 20 %. On flat data every row is identical — there is no
headroom without skew.

## License

MIT — see `LICENSE`.
