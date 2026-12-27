public import Auth0_Types

extension Auth0.Path.PromptsStep {
    public struct ScreenStep: Sendable {
        package let contract: Auth0Contracts.API
        package let prompt: String
        package let screen: String
    }
}

extension Auth0.Path.PromptsStep {
    public func screen(_ screen: String) -> Auth0.Path.PromptsStep.ScreenStep { .init(contract: contract, prompt: prompt, screen: screen) }
}
