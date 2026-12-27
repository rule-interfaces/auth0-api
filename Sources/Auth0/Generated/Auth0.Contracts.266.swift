public import Auth0_Contracts_4
public import Auth0_Types

extension Auth0.Path.Users.Item {
    public struct IdentitiesStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let provider: String
        package let userId: String
    }
}

extension Auth0.Path.Users.Item {
    public func identities(_ provider: String, _ userId: String) -> Auth0.Path.Users.Item.IdentitiesStep { .init(contract: contract, id: id, provider: provider, userId: userId) }
}

extension Auth0.Path.Users.Item.IdentitiesStep {
    public func delete() async throws(Auth0.Failure) -> [Auth0Contracts4.Users.Identities.Reply.Delete] {
        try await self.contract.users.identities.delete(id: self.id, provider: self.provider, userId: self.userId)
    }
}
