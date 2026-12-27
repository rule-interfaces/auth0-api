public import Auth0_Types

extension Auth0.Path.PromptsStep {
    public struct Screen: Sendable {
        package let contract: Auth0Contracts.API
        package let prompt: String
    }
}

extension Auth0.Path.PromptsStep {
    public var screen: Auth0.Path.PromptsStep.Screen { .init(contract: contract, prompt: prompt) }
}
