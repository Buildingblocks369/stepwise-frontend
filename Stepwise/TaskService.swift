import Foundation

enum TaskService {
    /// Fetches a task from Stepwise AI.
    /// Currently uses mock data. In production, this would call the AI service
    /// and parse the JSON response using AIResponseModels and StepConverter.
    /// - Parameters:
    ///   - query: User's question
    ///   - language: Language code ("en" or "hi")
    /// - Returns: A Task with steps ready for display
    static func fetchTask(for query: String, language: String = "en") async -> Task {
        // TODO: Replace with actual AI API call
        // Example integration:
        // let aiResponse = try await callStepwiseAI(question: query, language: language)
        // return StepConverter.convert(aiSteps: aiResponse, question: query, language: language)

        // Mock implementation for V1
        try? await _Concurrency.Task.sleep(nanoseconds: 1_000_000_000) // 1 second

        let lowercased = query.lowercased()
        if lowercased.contains("sleep") || lowercased.contains("kids") {
            return sleepTask
        }
        return wifiTask
    }

    /// Example: How to parse AI JSON response and convert to Task.
    /// This demonstrates the integration pattern for when the AI service is connected.
    static func parseAIResponse(_ jsonData: Data, question: String, language: String = "en") throws -> Task {
        let decoder = JSONDecoder()
        let aiSteps = try decoder.decode([AIStepResponse].self, from: jsonData)
        
        // Ensure max 7 steps
        let limitedSteps = Array(aiSteps.prefix(7))
        
        return StepConverter.convert(
            aiSteps: limitedSteps,
            question: question,
            language: language
        )
    }

    private static var wifiTask: Task {
        Task(
            id: UUID(),
            question: "How do I reset my Wi‑Fi router?",
            steps: [
                Step(id: 1, instruction: "Unplug your router from the power outlet.", reassurance: "Take your time—there's no rush.", symbol: "powerplug.fill"),
                Step(id: 2, instruction: "Wait 30 seconds.", reassurance: "This helps the router clear its memory.", symbol: "clock.fill"),
                Step(id: 3, instruction: "Plug the router back in and wait for the lights to turn solid.", reassurance: "Usually takes 1–2 minutes.", symbol: "powerplug"),
                Step(id: 4, instruction: "On your device, turn Wi‑Fi off and back on.", reassurance: "You've got this.", symbol: "wifi")
            ],
            youtubeSearchQuery: "how to reset wifi router"
        )
    }

    private static var sleepTask: Task {
        Task(
            id: UUID(),
            question: "How much sleep do kids need?",
            steps: [
                Step(id: 1, instruction: "Ages 3–5: About 10–13 hours of sleep each night.", reassurance: "Every child is different. This is a guide.", symbol: "bed.double.fill"),
                Step(id: 2, instruction: "Ages 6–12: About 9–12 hours of sleep.", reassurance: "Consistency helps more than perfect numbers.", symbol: "moon.stars.fill"),
                Step(id: 3, instruction: "Teens (13–18): About 8–10 hours.", reassurance: "Teens need more sleep than you might think.", symbol: "clock.fill")
            ],
            youtubeSearchQuery: "how much sleep do children need"
        )
    }
}
