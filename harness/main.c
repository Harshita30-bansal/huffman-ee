/*
 * SPDX-FileCopyrightText: 2026 Harshita
 * SPDX-License-Identifier: LGPL-2.1-only
 */

/**
 * @file
 * @brief   Runs the huffman_ee unit test suite on the host
 *
 * This is the same sequence RIOT uses in tests/unittests/main.c: start the
 * runner, run the suite, then let the runner print the statistics and return
 * its failure count as exit code.
 */

#include "embUnit.h"

void tests_huffman_ee(void);

int main(void)
{
    TESTS_START();
    tests_huffman_ee();
    return TESTS_END();
}
