public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_1
public import Coder
public import IETF_RFC_3339

extension Auth0.Path.EventStreams.Item {
    public struct Redeliver: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.EventStreams.Item {
    public var redeliver: Auth0.Path.EventStreams.Item.Redeliver { .init(contract: contract, id: id) }
}

extension Auth0.Path.EventStreams.Item.Redeliver {
    public func callAsFunction(
        dateFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        statuses: [String]? = nil,
        eventTypes: [Auth0Contracts2.EventStreams.Redeliver.RequestValues.CallAsFunction.EventTypes]? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateEventStreamRedeliveryResponseContent {
        try await self.contract.eventStreams.redeliver(
            id: self.id,
            Auth0Contracts2.EventStreams.Redeliver.RequestValues.CallAsFunction(dateFrom: dateFrom, dateTo: dateTo, statuses: statuses, eventTypes: eventTypes)
        )
    }
}
