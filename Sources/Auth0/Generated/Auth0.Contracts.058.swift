public import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_6

extension Auth0.Path {
    public struct Connections: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var connections: Auth0.Path.Connections { .init(contract: contract) }
}

extension Auth0.Path.Connections {
    public func list(
        perPage: Int64? = nil,
        page: Int64? = nil,
        includeTotals: Bool? = nil,
        from: String? = nil,
        take: Int64? = nil,
        strategy: [Auth0Contracts1.Connections.Request.ListQuery.Strategy]? = nil,
        name: String? = nil,
        fields: String? = nil,
        includeFields: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListConnectionsResponseContent {
        try await self.contract.connections.list(
            Auth0Contracts1.Connections.Request.ListQuery(
                perPage: perPage,
                page: page,
                includeTotals: includeTotals,
                from: from,
                take: take,
                strategy: strategy,
                name: name,
                fields: fields,
                includeFields: includeFields
            )
        )
    }

    public func create(
        name: String,
        strategy: Auth0Contracts1.Connections.Request.Create.Strategy,
        displayName: String? = nil,
        options: Auth0.ConnectionPropertiesOptions? = nil,
        enabledClients: [String]? = nil,
        isDomainConnection: Bool? = nil,
        showAsButton: Bool? = nil,
        realms: [String]? = nil,
        metadata: [String: String]? = nil,
        authentication: Auth0.ConnectionAuthenticationPurpose? = nil,
        connectedAccounts: Auth0.ConnectionConnectedAccountsPurpose? = nil,
        crossAppAccessRequestingApp: Auth0.CrossAppAccessRequestingApp? = nil,
        crossAppAccessResourceApp: Auth0.CreateCrossAppAccessResourceApp? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateConnectionResponseContent {
        try await self.contract.connections.create(
            Auth0Contracts1.Connections.Request.Create(
                name: name,
                strategy: strategy,
                displayName: displayName,
                options: options,
                enabledClients: enabledClients,
                isDomainConnection: isDomainConnection,
                showAsButton: showAsButton,
                realms: realms,
                metadata: metadata,
                authentication: authentication,
                connectedAccounts: connectedAccounts,
                crossAppAccessRequestingApp: crossAppAccessRequestingApp,
                crossAppAccessResourceApp: crossAppAccessResourceApp
            )
        )
    }
}
