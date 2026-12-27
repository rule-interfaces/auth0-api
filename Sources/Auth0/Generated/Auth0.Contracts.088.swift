import Auth0_Contracts_2
public import Auth0_Types

extension Auth0.Path.EventStreams.Item.Redeliver {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let eventId: String
    }
}

extension Auth0.Path.EventStreams.Item.Redeliver {
    public func callAsFunction(_ eventId: String) -> Auth0.Path.EventStreams.Item.Redeliver.Item { .init(contract: contract, id: id, eventId: eventId) }
}

extension Auth0.Path.EventStreams.Item.Redeliver.Item {
    public func update() async throws(Auth0.Failure) { try await self.contract.eventStreams.redeliver.update(id: self.id, eventId: self.eventId) }
}
