public import Auth0_Types

extension Auth0.Path.PromptsStep {
    public struct CustomText: Sendable {
        package let contract: Auth0Contracts.API
        package let prompt: String
    }
}

extension Auth0.Path.PromptsStep {
    public var customText: Auth0.Path.PromptsStep.CustomText { .init(contract: contract, prompt: prompt) }
}
