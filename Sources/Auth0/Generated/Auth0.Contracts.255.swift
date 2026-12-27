public import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4

extension Auth0.Path.Users.Item {
    public struct Identities: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var identities: Auth0.Path.Users.Item.Identities { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.Identities {
    public func create(
        provider: Auth0Contracts4.Users.Identities.Request.Create.Provider? = nil,
        connectionId: String? = nil,
        userId: Auth0.UserId? = nil,
        linkWith: String? = nil
    ) async throws(Auth0.Failure) -> [Auth0.UserIdentity] {
        try await self.contract.users.identities.create(
            id: self.id,
            Auth0Contracts4.Users.Identities.Request.Create(provider: provider, connectionId: connectionId, userId: userId, linkWith: linkWith)
        )
    }
}
