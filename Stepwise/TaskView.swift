import SwiftUI

/// Screen 3: Step-by-step mode.
/// One step at a time (default), or show all steps for fast users.
struct TaskView: View {
    let task: Task
    let onEditQuestion: () -> Void
    let onNewQuestion: () -> Void

    @State private var currentStepIndex = 0
    @State private var showAllSteps = false
    @State private var isCompleted = false

    private var currentStep: Step {
        task.steps[currentStepIndex]
    }

    private var isLastStep: Bool {
        currentStepIndex == task.steps.count - 1
    }

    var body: some View {
        Group {
            if isCompleted {
                CompletionView(onSolveAnother: onNewQuestion)
            } else if showAllSteps {
                allStepsView
            } else {
                guidedStepView
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(StepwiseTheme.backgroundTeal)
    }

    // MARK: - Guided mode (one step at a time)
    private var guidedStepView: some View {
        VStack(spacing: 24) {
            // Header: question + Edit / New question links
            VStack(spacing: 12) {
                Text(task.question)
                    .font(StepwiseTheme.title(.title2))
                    .fontWeight(.semibold)
                    .foregroundStyle(StepwiseTheme.textNavy)
                    .multilineTextAlignment(.center)

                HStack(spacing: 16) {
                    Button(CopyStrings.editQuestion) {
                        onEditQuestion()
                    }
                    .font(StepwiseTheme.caption(.footnote))
                    .foregroundStyle(StepwiseTheme.mutedGreen)

                    Text("·")
                        .foregroundStyle(StepwiseTheme.textNavy.opacity(0.5))

                    Button(CopyStrings.askNewQuestion) {
                        onNewQuestion()
                    }
                    .font(StepwiseTheme.caption(.footnote))
                    .foregroundStyle(StepwiseTheme.mutedGreen)
                }
            }
            .padding(.top, 24)

            Spacer()

            // Current step content
            stepContent(for: currentStep)

            Spacer()

            // Show all steps toggle
            Button(CopyStrings.showAllSteps) {
                showAllSteps = true
            }
            .font(StepwiseTheme.caption(.subheadline))
            .foregroundStyle(StepwiseTheme.mutedGreen)

            // Navigation
            HStack(spacing: 24) {
                Button {
                    if currentStepIndex > 0 {
                        currentStepIndex -= 1
                    }
                } label: {
                    Label(CopyStrings.back, systemImage: "chevron.left")
                        .font(StepwiseTheme.body())
                }
                .foregroundStyle(StepwiseTheme.textNavy)
                .disabled(currentStepIndex == 0)

                Spacer()

                Text("\(currentStepIndex + 1) \(CopyStrings.stepOf) \(task.steps.count)")
                    .font(StepwiseTheme.caption(.subheadline))
                    .foregroundStyle(StepwiseTheme.textNavy)

                Spacer()

                Button {
                    if isLastStep {
                        isCompleted = true
                    } else {
                        currentStepIndex += 1
                    }
                } label: {
                    Label(isLastStep ? CopyStrings.done : CopyStrings.next, systemImage: "chevron.right")
                        .font(StepwiseTheme.body(.headline))
                }
                .buttonStyle(.borderedProminent)
                .tint(StepwiseTheme.mutedGreen)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
    }

    // MARK: - All steps view (scrollable)
    private var allStepsView: some View {
        ScrollView {
            VStack(spacing: 32) {
                // Header
                VStack(spacing: 12) {
                    Text(task.question)
                        .font(StepwiseTheme.title(.title2))
                        .fontWeight(.semibold)
                        .foregroundStyle(StepwiseTheme.textNavy)
                        .multilineTextAlignment(.center)

                    HStack(spacing: 12) {
                        Button(CopyStrings.editQuestion) { onEditQuestion() }
                        Button(CopyStrings.askNewQuestion) { onNewQuestion() }
                    }
                    .font(StepwiseTheme.caption(.footnote))
                    .foregroundStyle(StepwiseTheme.mutedGreen)
                }
                .padding(.top, 24)

                Button(CopyStrings.guidedMode) {
                    showAllSteps = false
                }
                .font(StepwiseTheme.caption(.subheadline))
                .foregroundStyle(StepwiseTheme.mutedGreen)

                ForEach(Array(task.steps.enumerated()), id: \.element.id) { index, step in
                    stepContent(for: step, showStepNumber: index + 1, total: task.steps.count)
                }

                Button {
                    isCompleted = true
                } label: {
                    Label(CopyStrings.done, systemImage: "checkmark.circle")
                        .font(StepwiseTheme.body(.headline))
                }
                .buttonStyle(.borderedProminent)
                .tint(StepwiseTheme.mutedGreen)
                .padding(.top, 16)
                .padding(.bottom, 48)
            }
        }
    }

    // MARK: - Step content
    private func stepContent(for step: Step, showStepNumber: Int? = nil, total: Int? = nil) -> some View {
        VStack(spacing: 16) {
            if let num = showStepNumber, let tot = total {
                Text("\(num) \(CopyStrings.stepOf) \(tot)")
                    .font(StepwiseTheme.caption(.subheadline))
                    .foregroundStyle(StepwiseTheme.textNavy.opacity(0.7))
            }

            Image(systemName: step.symbol)
                .font(.system(size: 40, weight: .medium, design: .rounded))
                .foregroundStyle(StepwiseTheme.textNavy.opacity(0.7))

            Text(step.instruction)
                .font(StepwiseTheme.title(.title3))
                .foregroundStyle(StepwiseTheme.textNavy)
                .multilineTextAlignment(.center)

            if let reassurance = step.reassurance {
                Text(reassurance)
                    .font(StepwiseTheme.body(.subheadline))
                    .foregroundStyle(StepwiseTheme.textNavy.opacity(0.8))
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.6))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
