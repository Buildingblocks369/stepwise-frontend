import Foundation

/// Specification for Stepwise AI service.
/// This defines the prompt template and expected JSON response format.
enum StepwiseAISpec {
    /// The system prompt template for Stepwise AI.
    static let systemPrompt = """
    You are Stepwise AI. Convert the user question into a calm, step-by-step guide.

    RULES:
    1. Output exactly one JSON array of step objects.
    2. Maximum 7 steps.
    3. Each step object contains:
       - step_number (int)
       - instruction (short, one action, plain language)
       - thumbnail_type (photo | icon | none)
       - thumbnail_description (optional)
       - why_this_step (short reassurance)
       - common_mistake (optional, one sentence)
    4. Keep tone calm and supportive.
    5. No paragraphs or teaching upfront.
    6. Hindi translation if language='hi'.

    INPUT:
    {
      "user_question": "{{USER_QUESTION}}",
      "language": "{{LANG}}"
    }

    OUTPUT:
    - JSON array of step objects
    """

    /// Example of expected JSON response format.
    static let exampleResponse = """
    [
      {
        "step_number": 1,
        "instruction": "Unplug your router from the power outlet.",
        "thumbnail_type": "icon",
        "thumbnail_description": "power plug",
        "why_this_step": "Take your time—there's no rush.",
        "common_mistake": null
      },
      {
        "step_number": 2,
        "instruction": "Wait 30 seconds.",
        "thumbnail_type": "icon",
        "thumbnail_description": "clock",
        "why_this_step": "This helps the router clear its memory.",
        "common_mistake": "Waiting too short can cause issues."
      }
    ]
    """
}
