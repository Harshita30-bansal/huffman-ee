/*
 * SPDX-FileCopyrightText: 2026 Harshita
 * SPDX-License-Identifier: LGPL-2.1-only
 */

/**
 * @file
 * @brief   Minimal stand-in for RIOT's cpu_conf.h
 *
 * bitarithm.h includes this header for the CPU configuration in general, but
 * only ARCH_32_BIT is needed to compile the module and its tests. That value
 * is derived from the pointer size of the host that builds the code.
 */
#pragma once

#include <stdint.h>



#if UINTPTR_MAX > 0xFFFFFFFFu
#  define ARCH_32_BIT   (0)
#else
#  define ARCH_32_BIT   (1)
#endif
