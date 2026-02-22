import Foundation

enum TaskService {
    /// Set to `true` to skip the real API and use mock data (e.g. for offline testing).
    static var useMockForTesting = false

    /// Fetches a task from the Stepwise backend via POST to /api/getSteps.
    /// Parses the JSON response into [Step], builds a Task, and calls completion on the main queue.
    /// - Parameters:
    ///   - question: User's question
    ///   - language: User language code (e.g. "en", "hi")
    ///   - completion: Called with the Task on success, or nil on any failure (network, decode, etc.)
    static func fetchTaskFromBackend(question: String, language: String, completion: @escaping (Task?) -> Void) {
        guard let url = URL(string: StepwiseAPI.baseURL + StepwiseAPI.getStepsPath) else {
            DispatchQueue.main.async { completion(nil) }
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let body = GetStepsRequest(userQuestion: question, language: language)
        let encoder = JSONEncoder()
        guard let bodyData = try? encoder.encode(body) else {
            DispatchQueue.main.async { completion(nil) }
            return
        }
        request.httpBody = bodyData

        URLSession.shared.dataTask(with: request) { data, response, _ in
            guard let data = data,
                  let http = response as? HTTPURLResponse,
                  (200 ..< 300).contains(http.statusCode) else {
                DispatchQueue.main.async { completion(nil) }
                return
            }

            let aiSteps: [AIStepResponse]
            let decoder = JSONDecoder()
            if let wrapped = try? decoder.decode(GetStepsAPIResponse.self, from: data) {
                aiSteps = wrapped.steps
            } else if let direct = try? decoder.decode([AIStepResponse].self, from: data) {
                aiSteps = direct
            } else {
                DispatchQueue.main.async { completion(nil) }
                return
            }

            guard !aiSteps.isEmpty else {
                DispatchQueue.main.async { completion(nil) }
                return
            }
            let limitedSteps = Array(aiSteps.prefix(7))
            let task = StepConverter.convert(
                aiSteps: limitedSteps,
                question: question,
                language: language
            )
            DispatchQueue.main.async { completion(task) }
        }.resume()
    }

    /// Fetches mock task for offline/testing use. Call when useMockForTesting is true.
    /// - Parameters:
    ///   - question: User's question (used to pick mock content)
    ///   - completion: Called on main queue with a mock Task after a short delay
    static func fetchMockTask(question: String, completion: @escaping (Task?) -> Void) {
        DispatchQueue.global(qos: .userInitiated).async {
            Thread.sleep(forTimeInterval: 1.0)
            let lowercased = question.lowercased()
            let mock: Task = (lowercased.contains("sleep") || lowercased.contains("kids")) ? sleepTask : wifiTask
            DispatchQueue.main.async { completion(mock) }
        }
    }

    /// Async overload for callers that prefer async/await.
    static func fetchTask(for query: String, language: String = "en") async -> Task? {
        if useMockForTesting {
            return await withCheckedContinuation { continuation in
                fetchMockTask(question: query) { continuation.resume(returning: $0) }
            }
        }
        return await withCheckedContinuation { continuation in
            fetchTaskFromBackend(question: query, language: language) { continuation.resume(returning: $0) }
        }
    }

    /// Parses AI JSON response and converts to Task (e.g. for tests or custom payloads).
    static func parseAIResponse(_ jsonData: Data, question: String, language: String = "en") throws -> Task {
        let decoder = JSONDecoder()
        let aiSteps: [AIStepResponse]
        if let wrapped = try? decoder.decode(GetStepsAPIResponse.self, from: jsonData) {
            aiSteps = wrapped.steps
        } else {
            aiSteps = try decoder.decode([AIStepResponse].self, from: jsonData)
        }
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
