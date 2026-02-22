import SwiftUI

@main
struct StepwiseApp: App {
    var body: some Scene {
        WindowGroup {
            SearchView()
                .tint(StepwiseTheme.mutedGreen)
        }
    }
}
