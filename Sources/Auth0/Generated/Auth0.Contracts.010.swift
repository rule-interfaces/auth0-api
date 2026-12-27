import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_3
public import Auth0_Types_5

extension Auth0.Path.Actions.Modules.Item {
    public struct Versions: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Actions.Modules.Item {
    public var versions: Auth0.Path.Actions.Modules.Item.Versions { .init(contract: contract, id: id) }
}

extension Auth0.Path.Actions.Modules.Item.Versions {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Auth0.Failure) -> Auth0.GetActionModuleVersionsResponseContent {
        try await self.contract.actions.modules.versions.list(id: self.id, Auth0Contracts1.Actions.Modules.Versions.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create() async throws(Auth0.Failure) -> Auth0.CreateActionModuleVersionResponseContent { try await self.contract.actions.modules.versions.create(id: self.id) }
}
