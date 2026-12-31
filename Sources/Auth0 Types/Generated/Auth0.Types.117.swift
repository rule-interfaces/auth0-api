public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgConnectionUpdated: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventOrgConnectionUpdated.Event
        public var data: Auth0.EventStreamCloudEventOrgConnectionUpdated.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventOrgConnectionUpdated.Data) {
            self.data = data
            self.event = .organizationConnectionUpdated
        }

        private init(event: Auth0.EventStreamCloudEventOrgConnectionUpdated.Event, data: Auth0.EventStreamCloudEventOrgConnectionUpdated.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventOrgConnectionUpdated.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgConnectionUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationConnectionUpdated = "organization.connection.updated"
    }
}

extension Auth0.EventStreamCloudEventOrgConnectionUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventOrgConnectionUpdatedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventOrgConnectionUpdatedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
