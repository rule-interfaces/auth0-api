import Auth0_Contracts_3
public import Auth0_Types
public import JSON

extension Auth0.Path.PromptsStep {
    public struct Partials: Sendable {
        package let contract: Auth0Contracts.API
        package let prompt: String
    }
}

extension Auth0.Path.PromptsStep {
    public var partials: Auth0.Path.PromptsStep.Partials { .init(contract: contract, prompt: prompt) }
}

extension Auth0.Path.PromptsStep.Partials {
    public func get() async throws(Auth0.Failure) -> JSON { try await self.contract.prompts.partials.get(prompt: self.prompt) }

    public func replace(_ request: JSON) async throws(Auth0.Failure) { try await self.contract.prompts.partials.replace(prompt: self.prompt, request) }
}
