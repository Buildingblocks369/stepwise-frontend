import Foundation

/// User-facing copy in English and conversational Hindi.
/// Tone: calm, friendly, never shame or rush.
enum CopyStrings {
    // MARK: - Screen 1: Entry / Ask
    static let helperLine = "Ask anything. We'll break it down step by step."
    static let helperLineHindi = "कुछ भी पूछें। हम इसे आसान कदमों में समझाएँगे।"

    static let example1 = "How do I reset my Wi‑Fi router?"
    static let example2 = "How much sleep do kids need?"

    static let searchPlaceholder = "Type your question..."
    static let searchPlaceholderHindi = "अपना सवाल लिखें..."

    // MARK: - Screen 2: Processing
    static let processingMessage = "Got it. Let's take this one step at a time."
    static let processingMessageHindi = "ठीक है। हम इसे एक-एक कदम से करेंगे।"

    static let loadingHint = "Just a second..."
    static let loadingHintHindi = "बस एक सेकंड..."

    // MARK: - Screen 3: Step-by-step
    static let back = "Back"
    static let next = "Next"
    static let done = "Done"
    static let editQuestion = "Edit your question"
    static let askNewQuestion = "Ask a new question"
    static let showAllSteps = "Show all steps"
    static let guidedMode = "One step at a time"

    static let stepOf = "of"

    // MARK: - Screen 4: Completion
    static let completionTitle = "You're done."
    static let completionTitleHindi = "आपने कर दिया।"
    static let completionSubtitle = "Want help with something else?"
    static let completionSubtitleHindi = "कुछ और मदद चाहिए?"
    static let solveAnother = "Solve another problem"
    static let solveAnotherHindi = "किसी और समस्या का हल ढूँढें"

    // MARK: - Confusion / failure (never "error" or "I can't")
    static let needClarification = "Can you say that in a different way? I want to help."
    static let needClarificationHindi = "क्या आप दूसरे शब्दों में बता सकते हैं? मैं मदद करना चाहता हूँ।"
}
