#include "CxxCore.h"
#include <engine.h>

extern "C" int checksum_seed();

int Counter::bump() { return value += engine_step() * checksum_seed(); }
