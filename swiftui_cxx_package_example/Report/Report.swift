import DeviceActivity
import SwiftUI

@main
struct Report: DeviceActivityReportExtension {
    var body: some DeviceActivityReportScene {
        TotalScene { total in Text(total) }
    }
}

struct TotalScene: DeviceActivityReportScene {
    let context = DeviceActivityReport.Context("total")
    let content: (String) -> Text
    func makeConfiguration(representing data: DeviceActivityResults<DeviceActivityData>) async -> String { "0 min" }
}
