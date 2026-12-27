import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.TokenExchangeProfiles {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.TokenExchangeProfiles {
    public func callAsFunction(_ id: String) -> Auth0.Path.TokenExchangeProfiles.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.TokenExchangeProfiles.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetTokenExchangeProfileResponseContent { try await self.contract.tokenExchangeProfiles.get(id: self.id) }

    public func update(name: String? = nil, subjectTokenType: String? = nil) async throws(Auth0.Failure) {
        try await self.contract.tokenExchangeProfiles.update(id: self.id, Auth0Contracts4.TokenExchangeProfiles.Request.Update(name: name, subjectTokenType: subjectTokenType))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.tokenExchangeProfiles.delete(id: self.id) }
}
