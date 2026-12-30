// Also defined in Vendored.xcframework. Nothing calls either copy, so the
// linker has to strip them before it reports duplicate symbols, as Xcode does.
extern "C" int shared_checksum(int value) { return value * 31 + 7; }

// Pulls this object file into the link.
extern "C" int checksum_seed() { return 1; }
