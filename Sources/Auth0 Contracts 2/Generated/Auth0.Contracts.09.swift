public import Auth0_Types
public import Auth0_Types_4
public import Auth0_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts2.EventStreams {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deliveries: Deliveries.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: Auth0Contracts2.EventStreams.Deliveries.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListEventStreamDeliveriesResponseContent
            func get(id: String, eventId: String) async throws(Auth0.Failure) -> Auth0.GetEventStreamDeliveryHistoryResponseContent
        }
    }
}

extension Auth0Contracts2.EventStreams.Deliveries: HTTP.Interface {}

extension Auth0Contracts2.EventStreams.Deliveries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/event-streams"
        \.id
        "deliveries"
        HTTP.Query.form(Auth0Contracts2.EventStreams.Deliveries.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.EventStreams.Deliveries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/event-streams"
        \.id
        "deliveries"
        \.eventId
    }
}

extension Auth0Contracts2.EventStreams.Deliveries {
    public enum Request {}
}

extension Auth0Contracts2.EventStreams.Deliveries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var statuses: String?
        public var eventTypes: String?
        public var dateFrom: String?
        public var dateTo: String?
        public var from: String?
        public var take: Int64?

        public init(statuses: String? = nil, eventTypes: String? = nil, dateFrom: String? = nil, dateTo: String? = nil, from: String? = nil, take: Int64? = nil) {
            self.statuses = statuses
            self.eventTypes = eventTypes
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.from = from
            self.take = take
        }
    }
}
