import Auth0_Contracts_4
public import Auth0_Types

extension Auth0.Path.Users.Item {
    public struct Authenticators: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Users.Item {
    public var authenticators: Auth0.Path.Users.Item.Authenticators { .init(contract: contract, id: id) }
}

extension Auth0.Path.Users.Item.Authenticators {
    public func delete() async throws(Auth0.Failure) { try await self.contract.users.authenticators.delete(id: self.id) }
}
