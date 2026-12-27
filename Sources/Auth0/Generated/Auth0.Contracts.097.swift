public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path.Experimentation {
    public struct Segments: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Experimentation {
    public var segments: Auth0.Path.Experimentation.Segments { .init(contract: contract) }
}

extension Auth0.Path.Experimentation.Segments {
    public func list(
        from: String? = nil,
        take: Int64? = nil,
        type: Auth0Contracts2.Experimentation.Segments.Request.ListQuery.TypeValue? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListSegmentsResponseContent {
        try await self.contract.experimentation.segments.list(Auth0Contracts2.Experimentation.Segments.Request.ListQuery(from: from, take: take, type: type))
    }

    public func create(name: String, rules: [Auth0.SegmentRule], description: String? = nil) async throws(Auth0.Failure) -> Auth0.CreateSegmentResponseContent {
        try await self.contract.experimentation.segments.create(Auth0Contracts2.Experimentation.Segments.Request.Create(name: name, rules: rules, description: description))
    }
}
