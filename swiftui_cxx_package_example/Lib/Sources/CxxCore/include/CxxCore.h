#pragma once
#if __has_include(<swift/bridging>)
#include <swift/bridging>
#else
#define SWIFT_NAME(_name)
#endif

struct Counter {
  int value = 0;
  // Swift sees this as increment() only when <swift/bridging> is found.
  int bump() SWIFT_NAME(increment());
};
