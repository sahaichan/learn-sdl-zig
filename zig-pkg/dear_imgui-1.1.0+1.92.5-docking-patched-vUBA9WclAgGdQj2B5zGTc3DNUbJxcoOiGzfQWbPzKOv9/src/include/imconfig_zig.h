//! See all `flags` in `build.zig`.

#pragma once
#include <stdio.h>

extern "C" void __imgui_zig_assert(bool);
extern "C" void __imgui_zig_log(const char *);

#define IMGUI_DEBUG_PRINTF(_FMT,...) do {\
  char buf[4096];\
  int len = snprintf(buf, sizeof(buf), _FMT, __VA_ARGS__);\
  if (len >= sizeof(buf)) buf[sizeof(buf) - 1] = 0;\
  __imgui_zig_log(buf);\
} while (0)

#ifdef NDEBUG
  #define IM_ASSERT(_EXPR) __imgui_zig_assert(_EXPR)
#else
  #define IM_ASSERT(_EXPR) ((void)0)
#endif
