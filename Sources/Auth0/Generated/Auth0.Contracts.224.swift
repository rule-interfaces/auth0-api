import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_6
public import JSON

extension Auth0.Path.Sessions {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Sessions {
    public func callAsFunction(_ id: String) -> Auth0.Path.Sessions.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Sessions.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetSessionResponseContent { try await self.contract.sessions.get(id: self.id) }

    public func update(sessionMetadata: JSON? = nil) async throws(Auth0.Failure) -> Auth0.UpdateSessionResponseContent {
        try await self.contract.sessions.update(id: self.id, Auth0Contracts4.Sessions.Request.Update(sessionMetadata: sessionMetadata))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.sessions.delete(id: self.id) }

    public func revoke() async throws(Auth0.Failure) { try await self.contract.sessions.revoke(id: self.id) }
}
