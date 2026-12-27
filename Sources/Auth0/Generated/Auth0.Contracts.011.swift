import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.Actions.Modules.Item {
    public struct VersionsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let versionId: String
    }
}

extension Auth0.Path.Actions.Modules.Item {
    public func versions(_ versionId: String) -> Auth0.Path.Actions.Modules.Item.VersionsStep { .init(contract: contract, id: id, versionId: versionId) }
}

extension Auth0.Path.Actions.Modules.Item.VersionsStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetActionModuleVersionResponseContent { try await self.contract.actions.modules.versions.get(id: self.id, versionId: self.versionId) }
}
