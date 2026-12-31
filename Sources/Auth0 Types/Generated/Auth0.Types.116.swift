public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgConnectionRemoved: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventOrgConnectionRemoved.Event
        public var data: Auth0.EventStreamCloudEventOrgConnectionRemoved.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventOrgConnectionRemoved.Data) {
            self.data = data
            self.event = .organizationConnectionRemoved
        }

        private init(event: Auth0.EventStreamCloudEventOrgConnectionRemoved.Event, data: Auth0.EventStreamCloudEventOrgConnectionRemoved.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventOrgConnectionRemoved.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgConnectionRemoved {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationConnectionRemoved = "organization.connection.removed"
    }
}

extension Auth0.EventStreamCloudEventOrgConnectionRemoved {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventOrgConnectionRemovedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventOrgConnectionRemovedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
