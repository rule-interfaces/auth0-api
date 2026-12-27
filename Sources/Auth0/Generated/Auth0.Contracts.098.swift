public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.Experimentation.Segments {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Experimentation.Segments {
    public func callAsFunction(_ id: String) -> Auth0.Path.Experimentation.Segments.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Experimentation.Segments.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetSegmentResponseContent { try await self.contract.experimentation.segments.get(id: self.id) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        rules: [Auth0.SegmentRule]? = nil,
        status: Auth0Contracts2.Experimentation.Segments.Request.Update.Status? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateSegmentResponseContent {
        try await self.contract.experimentation.segments.update(
            id: self.id,
            Auth0Contracts2.Experimentation.Segments.Request.Update(name: name, description: description, rules: rules, status: status)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.experimentation.segments.delete(id: self.id) }
}
