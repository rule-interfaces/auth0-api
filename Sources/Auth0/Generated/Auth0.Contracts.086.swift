import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_4

extension Auth0.Path.EventStreams.Item.Deliveries {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let eventId: String
    }
}

extension Auth0.Path.EventStreams.Item.Deliveries {
    public func callAsFunction(_ eventId: String) -> Auth0.Path.EventStreams.Item.Deliveries.Item { .init(contract: contract, id: id, eventId: eventId) }
}

extension Auth0.Path.EventStreams.Item.Deliveries.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetEventStreamDeliveryHistoryResponseContent { try await self.contract.eventStreams.deliveries.get(id: self.id, eventId: self.eventId) }
}
