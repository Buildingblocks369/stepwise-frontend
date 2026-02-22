import SwiftUI

/// Screen 2: Feedback / Processing state.
/// Reduces anxiety with calm, reassuring language. Always visible during loading.
struct ProcessingView: View {
    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            ProgressView()
                .scaleEffect(1.2)
                .tint(StepwiseTheme.mutedGreen)

            VStack(spacing: 8) {
                Text(CopyStrings.processingMessage)
                    .font(StepwiseTheme.title(.title3))
                    .foregroundStyle(StepwiseTheme.textNavy)
                    .multilineTextAlignment(.center)

                Text(CopyStrings.loadingHintHindi)
                    .font(StepwiseTheme.body(.subheadline))
                    .foregroundStyle(StepwiseTheme.textNavy.opacity(0.8))
            }
            .padding(.horizontal, 32)

            Spacer()
        }
    }
}
