import Foundation

/// Models matching the Stepwise AI JSON response format.
struct AIStepResponse: Codable {
    let stepNumber: Int
    let instruction: String
    let thumbnailType: ThumbnailType
    let thumbnailDescription: String?
    let whyThisStep: String
    let commonMistake: String?

    enum CodingKeys: String, CodingKey {
        case stepNumber = "step_number"
        case instruction
        case thumbnailType = "thumbnail_type"
        case thumbnailDescription = "thumbnail_description"
        case whyThisStep = "why_this_step"
        case commonMistake = "common_mistake"
    }

    enum ThumbnailType: String, Codable {
        case photo
        case icon
        case none
    }
}

/// Converter from AI response format to app's Task/Step models.
enum StepConverter {
    /// Converts AI response array into a Task with Steps.
    /// - Parameters:
    ///   - aiSteps: Array of steps from AI response
    ///   - question: The original user question
    ///   - language: Language code ("en" or "hi")
    /// - Returns: A Task ready for the app
    static func convert(
        aiSteps: [AIStepResponse],
        question: String,
        language: String = "en"
    ) -> Task {
        let steps = aiSteps.map { aiStep in
            Step(
                id: aiStep.stepNumber,
                instruction: aiStep.instruction,
                reassurance: aiStep.whyThisStep,
                symbol: symbolForThumbnail(aiStep.thumbnailType, description: aiStep.thumbnailDescription)
            )
        }

        return Task(
            id: UUID(),
            question: question,
            steps: steps,
            youtubeSearchQuery: generateYouTubeQuery(for: question)
        )
    }

    /// Maps thumbnail type/description to SF Symbol name.
    private static func symbolForThumbnail(_ type: AIStepResponse.ThumbnailType, description: String?) -> String {
        switch type {
        case .none:
            return "circle.fill"
        case .icon:
            // Map common descriptions to SF Symbols
            if let desc = description?.lowercased() {
                switch desc {
                case "power plug", "plug", "power":
                    return "powerplug.fill"
                case "clock", "time", "wait":
                    return "clock.fill"
                case "wifi", "wi-fi", "wireless":
                    return "wifi"
                case "bed", "sleep":
                    return "bed.double.fill"
                case "moon", "night":
                    return "moon.stars.fill"
                default:
                    return "circle.fill"
                }
            }
            return "circle.fill"
        case .photo:
            // For photos, use a generic image icon (V1 doesn't support photos)
            return "photo.fill"
        }
    }

    /// Generates a YouTube search query from the question.
    private static func generateYouTubeQuery(for question: String) -> String {
        // Simple: use the question as-is, or extract key terms
        // In production, this could be more sophisticated
        return question.lowercased()
    }
}
