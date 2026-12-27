public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_6
public import JSON

extension Auth0.Path.ConnectionProfiles {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.ConnectionProfiles {
    public func callAsFunction(_ id: String) -> Auth0.Path.ConnectionProfiles.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.ConnectionProfiles.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetConnectionProfileResponseContent { try await self.contract.connectionProfiles.get(id: self.id) }

    public func update(
        name: String? = nil,
        organization: Auth0.ConnectionProfileOrganization? = nil,
        connectionNamePrefixTemplate: String? = nil,
        enabledFeatures: [Auth0Contracts1.ConnectionProfiles.Request.Update.EnabledFeatures]? = nil,
        connectionConfig: JSON? = nil,
        strategyOverrides: Auth0.ConnectionProfileStrategyOverrides? = nil,
        provisioning: Auth0.ConnectionProfileProvisioning? = nil,
        crossAppAccessResourceApp: Auth0.ConnectionProfileCrossAppAccessResourceApp? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateConnectionProfileResponseContent {
        try await self.contract.connectionProfiles.update(
            id: self.id,
            Auth0Contracts1.ConnectionProfiles.Request.Update(
                name: name,
                organization: organization,
                connectionNamePrefixTemplate: connectionNamePrefixTemplate,
                enabledFeatures: enabledFeatures,
                connectionConfig: connectionConfig,
                strategyOverrides: strategyOverrides,
                provisioning: provisioning,
                crossAppAccessResourceApp: crossAppAccessResourceApp
            )
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.connectionProfiles.delete(id: self.id) }
}
