import Greeting
import SwiftUI

// Main-actor isolated under SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor. Without it, Swift 6 rejects it:
// "var 'launches' is not concurrency-safe because it is nonisolated global shared mutable state".
var launches = 0

extension EnvironmentValues {
    // An optional entry without `= nil`, which Xcode accepts.
    @Entry var accent: String?
}

@main
struct ExampleApp: App {
    init() { launches += 1 }

    var body: some Scene {
        WindowGroup {
            VStack {
                Text("Hello")
                Text(greeting())
                Text(verbatim: "launches: \(launches)")
            }
        }
    }
}
