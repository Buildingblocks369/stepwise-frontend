import SwiftUI

/// Screen 4: Completion state.
/// Simple, positive, closure and invitation back.
struct CompletionView: View {
    let onSolveAnother: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 64, weight: .medium, design: .rounded))
                .foregroundStyle(StepwiseTheme.mutedGreen)

            VStack(spacing: 8) {
                Text(CopyStrings.completionTitle)
                    .font(StepwiseTheme.title(.title2))
                    .foregroundStyle(StepwiseTheme.textNavy)

                Text(CopyStrings.completionTitleHindi)
                    .font(StepwiseTheme.body(.subheadline))
                    .foregroundStyle(StepwiseTheme.textNavy.opacity(0.8))

                Text(CopyStrings.completionSubtitle)
                    .font(StepwiseTheme.body(.body))
                    .foregroundStyle(StepwiseTheme.textNavy.opacity(0.9))
                    .multilineTextAlignment(.center)
            }

            Button(action: onSolveAnother) {
                VStack(spacing: 4) {
                    Text(CopyStrings.solveAnother)
                        .font(StepwiseTheme.body(.headline))
                    Text(CopyStrings.solveAnotherHindi)
                        .font(StepwiseTheme.caption(.footnote))
                }
            }
            .buttonStyle(.borderedProminent)
            .tint(StepwiseTheme.mutedGreen)
            .padding(.top, 16)

            Spacer()
        }
        .padding(.horizontal, 32)
    }
}
