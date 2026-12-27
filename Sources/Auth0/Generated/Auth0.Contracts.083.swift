public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_6

extension Auth0.Path {
    public struct EventStreams: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var eventStreams: Auth0.Path.EventStreams { .init(contract: contract) }
}

extension Auth0.Path.EventStreams {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListEventStreamsResponseContent {
        try await self.contract.eventStreams.list(Auth0Contracts2.EventStreams.Request.ListQuery(from: from, take: take))
    }

    public func create(_ request: Auth0Contracts2.EventStreams.Request.CreateBody) async throws(Auth0.Failure) -> Auth0.CreateEventStreamResponseContent {
        try await self.contract.eventStreams.create(request)
    }
}
