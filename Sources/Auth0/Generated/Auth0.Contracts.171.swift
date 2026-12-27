import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.Organizations.Name {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let name: String
    }
}

extension Auth0.Path.Organizations.Name {
    public func callAsFunction(_ name: String) -> Auth0.Path.Organizations.Name.Item { .init(contract: contract, name: name) }
}

extension Auth0.Path.Organizations.Name.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetOrganizationByNameResponseContent { try await self.contract.organizations.name.get(name: self.name) }
}
