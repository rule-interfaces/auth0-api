import Auth0_Contracts_4
public import Auth0_Types

extension Auth0.Path.SelfServiceProfiles.Item {
    public struct CustomTextStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let language: String
        package let page: String
    }
}

extension Auth0.Path.SelfServiceProfiles.Item {
    public func customText(_ language: String, _ page: String) -> Auth0.Path.SelfServiceProfiles.Item.CustomTextStep { .init(contract: contract, id: id, language: language, page: page) }
}

extension Auth0.Path.SelfServiceProfiles.Item.CustomTextStep {
    public func list() async throws(Auth0.Failure) -> [String: String] { try await self.contract.selfServiceProfiles.customText.list(id: self.id, language: self.language, page: self.page) }

    public func replace(_ request: [String: String]) async throws(Auth0.Failure) -> [String: String] {
        try await self.contract.selfServiceProfiles.customText.replace(id: self.id, language: self.language, page: self.page, request)
    }
}
