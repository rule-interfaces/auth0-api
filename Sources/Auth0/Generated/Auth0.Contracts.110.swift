import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Groups.Item {
    public struct Members: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Groups.Item {
    public var members: Auth0.Path.Groups.Item.Members { .init(contract: contract, id: id) }
}

extension Auth0.Path.Groups.Item.Members {
    public func get(fields: String? = nil, includeFields: Bool? = nil, from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.GetGroupMembersResponseContent {
        try await self.contract.groups.members.get(id: self.id, Auth0Contracts2.Groups.Members.Request.GetQuery(fields: fields, includeFields: includeFields, from: from, take: take))
    }
}
