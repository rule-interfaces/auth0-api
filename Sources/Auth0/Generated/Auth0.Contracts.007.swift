import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5

extension Auth0.Path.Actions {
    public struct Modules: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Actions {
    public var modules: Auth0.Path.Actions.Modules { .init(contract: contract) }
}

extension Auth0.Path.Actions.Modules {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Auth0.Failure) -> Auth0.GetActionModulesResponseContent {
        try await self.contract.actions.modules.list(Auth0Contracts1.Actions.Modules.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(
        name: String,
        code: String,
        secrets: [Auth0.ActionModuleSecretRequest]? = nil,
        dependencies: [Auth0.ActionModuleDependencyRequest]? = nil,
        apiVersion: String? = nil,
        publish: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateActionModuleResponseContent {
        try await self.contract.actions.modules.create(
            Auth0Contracts1.Actions.Modules.Request.Create(name: name, code: code, secrets: secrets, dependencies: dependencies, apiVersion: apiVersion, publish: publish)
        )
    }
}
