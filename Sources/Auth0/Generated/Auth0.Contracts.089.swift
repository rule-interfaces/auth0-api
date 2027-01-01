public import Async_Sequence
public import Auth0_Contracts_2

extension Auth0.Path {
    public struct Events: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var events: Auth0.Path.Events { .init(contract: contract) }
}

extension Auth0.Path.Events {
    public func get(
        from: String? = nil,
        fromTimestamp: String? = nil,
        eventType: [Auth0Contracts2.Events.Request.GetQuery.EventType]? = nil
    ) async throws(Auth0.Failure) -> Async.Sequence.Witness<Auth0.EventStreamSubscribeEventsResponseContent, Auth0.Failure> {
        try await self.contract.events.get(Auth0Contracts2.Events.Request.GetQuery(from: from, fromTimestamp: fromTimestamp, eventType: eventType))
    }
}
