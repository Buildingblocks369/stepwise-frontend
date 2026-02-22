import SwiftUI

struct SearchView: View {
    @State private var query = ""
    @State private var isLoading = false
    @State private var task: Task?
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            Group {
                if isLoading {
                    ProcessingView()
                } else {
                    searchEntryContent
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(StepwiseTheme.backgroundTeal)
            .navigationDestination(item: $task) { t in
                TaskView(
                    task: t,
                    onEditQuestion: { query = t.question; task = nil },
                    onNewQuestion: { query = ""; task = nil }
                )
            }
        }
    }

    private var searchEntryContent: some View {
        VStack(spacing: 28) {
            Spacer()

            // Google-style search box as main focus
            HStack(spacing: 12) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 20, weight: .medium, design: .rounded))
                    .foregroundStyle(StepwiseTheme.textNavy.opacity(0.6))

                TextField(CopyStrings.searchPlaceholder, text: $query)
                    .font(StepwiseTheme.body())
                    .submitLabel(.search)
                    .onSubmit { performSearch() }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(Color.white.opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Text(CopyStrings.helperLine)
                .font(StepwiseTheme.body(.subheadline))
                .foregroundStyle(StepwiseTheme.textNavy.opacity(0.8))
                .multilineTextAlignment(.center)

            // Tappable example questions
            VStack(spacing: 12) {
                Text(CopyStrings.example1)
                    .font(StepwiseTheme.body(.subheadline))
                    .foregroundStyle(StepwiseTheme.mutedGreen)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                    .onTapGesture { query = CopyStrings.example1 }

                Text(CopyStrings.example2)
                    .font(StepwiseTheme.body(.subheadline))
                    .foregroundStyle(StepwiseTheme.mutedGreen)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                    .onTapGesture { query = CopyStrings.example2 }
            }

            if let error = errorMessage {
                Text(error)
                    .font(StepwiseTheme.caption())
                    .foregroundStyle(StepwiseTheme.textNavy.opacity(0.8))
            }

            Button {
                performSearch()
            } label: {
                Text("Search")
                    .font(StepwiseTheme.body(.headline))
            }
            .buttonStyle(.borderedProminent)
            .tint(StepwiseTheme.mutedGreen)
            .disabled(query.trimmingCharacters(in: .whitespaces).isEmpty)

            Spacer()
        }
        .padding(.horizontal, 32)
    }

    private func performSearch() {
        guard !query.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        errorMessage = nil
        isLoading = true

        let userLanguage = Locale.current.language.languageCode?.identifier ?? "en"
        let question = query.trimmingCharacters(in: .whitespaces)

        if TaskService.useMockForTesting {
            TaskService.fetchMockTask(question: question) { result in
                applySearchResult(result)
            }
        } else {
            TaskService.fetchTaskFromBackend(question: question, language: userLanguage) { result in
                applySearchResult(result)
            }
        }
    }

    private func applySearchResult(_ result: Task?) {
        if let result = result {
            task = result
            errorMessage = nil
        } else {
            errorMessage = "Something went wrong. Try again."
        }
        isLoading = false
    }
}
