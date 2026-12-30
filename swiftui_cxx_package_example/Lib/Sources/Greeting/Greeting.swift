import CxxCore
import Vendored

public func greeting() -> String {
    var counter = Counter()
    // SWIFT_NAME (from <swift/bridging>) imports bump() as increment().
    return "incremented to \(counter.increment()), vendored \(vendored_version())"
}
