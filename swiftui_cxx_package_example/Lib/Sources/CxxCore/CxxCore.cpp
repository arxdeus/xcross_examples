#include "CxxCore.h"
#include <engine.h>

int Counter::bump() { return value += engine_step(); }
