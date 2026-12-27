import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_5

extension Auth0.Path.EventStreams.Item {
    public struct Deliveries: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.EventStreams.Item {
    public var deliveries: Auth0.Path.EventStreams.Item.Deliveries { .init(contract: contract, id: id) }
}

extension Auth0.Path.EventStreams.Item.Deliveries {
    public func list(
        statuses: String? = nil,
        eventTypes: String? = nil,
        dateFrom: String? = nil,
        dateTo: String? = nil,
        from: String? = nil,
        take: Int64? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListEventStreamDeliveriesResponseContent {
        try await self.contract.eventStreams.deliveries.list(
            id: self.id,
            Auth0Contracts2.EventStreams.Deliveries.Request.ListQuery(statuses: statuses, eventTypes: eventTypes, dateFrom: dateFrom, dateTo: dateTo, from: from, take: take)
        )
    }
}
