#include "CxxCore.h"
#include <engine.h>

extern "C" int checksum_seed();
extern "C" int vendored_version(); // in Vendored.xcframework

int Counter::bump() { return value += engine_step() * checksum_seed() * vendored_version(); }
