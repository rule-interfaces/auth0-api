public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path.LogStreams {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.LogStreams {
    public func callAsFunction(_ id: String) -> Auth0.Path.LogStreams.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.LogStreams.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetLogStreamResponseContent { try await self.contract.logStreams.get(id: self.id) }

    public func update(
        name: String? = nil,
        status: Auth0Contracts3.LogStreams.Request.Update.Status? = nil,
        isPriority: Bool? = nil,
        filters: [Auth0.LogStreamFilter]? = nil,
        piiConfig: Auth0.LogStreamPiiConfig? = nil,
        sink: Auth0.LogStreamSinkPatch? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateLogStreamResponseContent {
        try await self.contract.logStreams.update(
            id: self.id,
            Auth0Contracts3.LogStreams.Request.Update(name: name, status: status, isPriority: isPriority, filters: filters, piiConfig: piiConfig, sink: sink)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.logStreams.delete(id: self.id) }
}
