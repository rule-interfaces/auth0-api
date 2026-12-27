public import Auth0_Types

extension Auth0.Path {
    public struct PromptsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let prompt: String
    }
}

extension Auth0.Path {
    public func prompts(_ prompt: String) -> Auth0.Path.PromptsStep { .init(contract: contract, prompt: prompt) }
}
