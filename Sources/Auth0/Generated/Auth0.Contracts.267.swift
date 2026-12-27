import Auth0_Contracts_4
public import Auth0_Types

extension Auth0.Path.Users.Item {
    public struct MultifactorStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let provider: String
    }
}

extension Auth0.Path.Users.Item {
    public func multifactor(_ provider: String) -> Auth0.Path.Users.Item.MultifactorStep { .init(contract: contract, id: id, provider: provider) }
}

extension Auth0.Path.Users.Item.MultifactorStep {
    public func delete() async throws(Auth0.Failure) { try await self.contract.users.multifactor.delete(id: self.id, provider: self.provider) }
}
