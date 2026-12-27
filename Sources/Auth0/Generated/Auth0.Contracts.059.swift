import Auth0_Contracts_1
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Auth0_Types_6
public import HTTP
public import HTTP_Router_Reply

extension Auth0.Path.Connections {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Connections {
    public func callAsFunction(_ id: String) -> Auth0.Path.Connections.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Connections.Item {
    public func get(fields: String? = nil, includeFields: Bool? = nil) async throws(Auth0.Failure) -> Auth0.GetConnectionResponseContent {
        try await self.contract.connections.get(id: self.id, Auth0Contracts1.Connections.Request.GetQuery(fields: fields, includeFields: includeFields))
    }

    public func update(
        displayName: String? = nil,
        options: Auth0.UpdateConnectionOptions? = nil,
        enabledClients: [String]? = nil,
        isDomainConnection: Bool? = nil,
        showAsButton: Bool? = nil,
        realms: [String]? = nil,
        metadata: [String: String]? = nil,
        authentication: Auth0.ConnectionAuthenticationPurpose? = nil,
        connectedAccounts: Auth0.ConnectionConnectedAccountsPurpose? = nil,
        crossAppAccessRequestingApp: Auth0.CrossAppAccessRequestingApp? = nil,
        crossAppAccessResourceApp: Auth0.UpdateCrossAppAccessResourceApp? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateConnectionResponseContent {
        try await self.contract.connections.update(
            id: self.id,
            Auth0Contracts1.Connections.Request.Update(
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

    public func delete() async throws(Auth0.Failure) { _ = try await self.contract.connections.delete(id: self.id) }

    public func deleteReply() async throws(Auth0.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> { try await self.contract.connections.delete(id: self.id) }
}
