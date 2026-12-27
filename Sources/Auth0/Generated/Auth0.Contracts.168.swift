import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.NetworkAcls {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.NetworkAcls {
    public func callAsFunction(_ id: String) -> Auth0.Path.NetworkAcls.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.NetworkAcls.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetNetworkAclsResponseContent { try await self.contract.networkAcls.get(id: self.id) }

    public func replace(description: String, active: Bool, rule: Auth0.NetworkAclRule, priority: Double? = nil) async throws(Auth0.Failure) -> Auth0.SetNetworkAclsResponseContent {
        try await self.contract.networkAcls.replace(id: self.id, Auth0Contracts3.NetworkAcls.Request.Replace(description: description, active: active, rule: rule, priority: priority))
    }

    public func update(
        description: String? = nil,
        active: Bool? = nil,
        priority: Double? = nil,
        rule: Auth0.NetworkAclRule? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateNetworkAclResponseContent {
        try await self.contract.networkAcls.update(id: self.id, Auth0Contracts3.NetworkAcls.Request.Update(description: description, active: active, priority: priority, rule: rule))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.networkAcls.delete(id: self.id) }
}
