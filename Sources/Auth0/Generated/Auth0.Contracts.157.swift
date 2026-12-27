import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4

extension Auth0.Path.Keys {
    public struct NetworkAcls: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Keys {
    public var networkAcls: Auth0.Path.Keys.NetworkAcls { .init(contract: contract) }
}

extension Auth0.Path.Keys.NetworkAcls {
    public func list() async throws(Auth0.Failure) -> Auth0.GetAllKeysNetworkAclsResponseContent { try await self.contract.keys.networkAcls.list() }

    public func create(name: String, value: String) async throws(Auth0.Failure) -> Auth0.CreateKeysNetworkAclsResponseContent {
        try await self.contract.keys.networkAcls.create(Auth0Contracts3.Keys.NetworkAcls.Request.Create(name: name, value: value))
    }
}
