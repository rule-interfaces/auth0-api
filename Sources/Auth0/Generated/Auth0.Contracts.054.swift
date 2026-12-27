public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4
public import Auth0_Types_6
public import JSON

extension Auth0.Path {
    public struct ConnectionProfiles: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var connectionProfiles: Auth0.Path.ConnectionProfiles { .init(contract: contract) }
}

extension Auth0.Path.ConnectionProfiles {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListConnectionProfilesPaginatedResponseContent {
        try await self.contract.connectionProfiles.list(Auth0Contracts1.ConnectionProfiles.Request.ListQuery(from: from, take: take))
    }

    public func create(
        name: String,
        organization: Auth0.ConnectionProfileOrganization? = nil,
        connectionNamePrefixTemplate: String? = nil,
        enabledFeatures: [Auth0Contracts1.ConnectionProfiles.Request.Create.EnabledFeatures]? = nil,
        connectionConfig: JSON? = nil,
        strategyOverrides: Auth0.ConnectionProfileStrategyOverrides? = nil,
        provisioning: Auth0.ConnectionProfileProvisioning? = nil,
        crossAppAccessResourceApp: Auth0.ConnectionProfileCrossAppAccessResourceApp? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateConnectionProfileResponseContent {
        try await self.contract.connectionProfiles.create(
            Auth0Contracts1.ConnectionProfiles.Request.Create(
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
}
