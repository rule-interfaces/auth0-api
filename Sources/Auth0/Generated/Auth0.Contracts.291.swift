import Auth0_Contracts_3
public import Auth0_Types
public import JSON

extension Auth0.Path.PromptsStep {
    public struct CustomTextStep: Sendable {
        package let contract: Auth0Contracts.API
        package let prompt: String
        package let language: String
    }
}

extension Auth0.Path.PromptsStep {
    public func customText(_ language: String) -> Auth0.Path.PromptsStep.CustomTextStep { .init(contract: contract, prompt: prompt, language: language) }
}

extension Auth0.Path.PromptsStep.CustomTextStep {
    public func get() async throws(Auth0.Failure) -> JSON { try await self.contract.prompts.customText.get(prompt: self.prompt, language: self.language) }

    public func replace(_ request: JSON) async throws(Auth0.Failure) { try await self.contract.prompts.customText.replace(prompt: self.prompt, language: self.language, request) }
}
