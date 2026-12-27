public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_6
public import JSON

extension Auth0.Path.EventStreams {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.EventStreams {
    public func callAsFunction(_ id: String) -> Auth0.Path.EventStreams.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.EventStreams.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetEventStreamResponseContent { try await self.contract.eventStreams.get(id: self.id) }

    public func update(
        name: String? = nil,
        subscriptions: [Auth0.EventStreamSubscription]? = nil,
        destination: Auth0.EventStreamDestinationPatch? = nil,
        status: Auth0Contracts2.EventStreams.Request.Update.Status? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateEventStreamResponseContent {
        try await self.contract.eventStreams.update(id: self.id, Auth0Contracts2.EventStreams.Request.Update(name: name, subscriptions: subscriptions, destination: destination, status: status))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.eventStreams.delete(id: self.id) }

    public func test(eventType: Auth0Contracts2.EventStreams.Request.Test.EventType, data: JSON? = nil) async throws(Auth0.Failure) -> Auth0.CreateEventStreamTestEventResponseContent {
        try await self.contract.eventStreams.test(id: self.id, Auth0Contracts2.EventStreams.Request.Test(eventType: eventType, data: data))
    }
}
