// Prebuilt into Vendored.xcframework by build.sh. The object also defines
// shared_checksum(), which the CxxCore target compiles from source too.
extern "C" int shared_checksum(int value) { return value * 31 + 7; }

extern "C" int vendored_version() { return 42; }
