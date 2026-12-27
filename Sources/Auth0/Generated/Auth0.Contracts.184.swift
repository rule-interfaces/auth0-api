import Auth0_Contracts_3
public import Auth0_Types

extension Auth0.Path.Organizations.Item {
    public struct ClientGrantsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let grantId: String
    }
}

extension Auth0.Path.Organizations.Item {
    public func clientGrants(_ grantId: String) -> Auth0.Path.Organizations.Item.ClientGrantsStep { .init(contract: contract, id: id, grantId: grantId) }
}

extension Auth0.Path.Organizations.Item.ClientGrantsStep {
    public func delete() async throws(Auth0.Failure) { try await self.contract.organizations.clientGrants.delete(id: self.id, grantId: self.grantId) }
}
