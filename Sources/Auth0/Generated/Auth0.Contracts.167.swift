import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path {
    public struct NetworkAcls: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var networkAcls: Auth0.Path.NetworkAcls { .init(contract: contract) }
}

extension Auth0.Path.NetworkAcls {
    public func list(page: Int64? = nil, perPage: Int64? = nil, includeTotals: Bool? = nil) async throws(Auth0.Failure) -> Auth0.ListNetworkAclsResponseContent {
        try await self.contract.networkAcls.list(Auth0Contracts3.NetworkAcls.Request.ListQuery(page: page, perPage: perPage, includeTotals: includeTotals))
    }

    public func create(description: String, active: Bool, rule: Auth0.NetworkAclRule, priority: Double? = nil) async throws(Auth0.Failure) {
        try await self.contract.networkAcls.create(Auth0Contracts3.NetworkAcls.Request.Create(description: description, active: active, rule: rule, priority: priority))
    }
}
