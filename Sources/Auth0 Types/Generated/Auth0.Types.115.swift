public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgConnectionAdded: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventOrgConnectionAdded.Event
        public var data: Auth0.EventStreamCloudEventOrgConnectionAdded.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventOrgConnectionAdded.Data) {
            self.data = data
            self.event = .organizationConnectionAdded
        }

        private init(event: Auth0.EventStreamCloudEventOrgConnectionAdded.Event, data: Auth0.EventStreamCloudEventOrgConnectionAdded.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventOrgConnectionAdded.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgConnectionAdded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationConnectionAdded = "organization.connection.added"
    }
}

extension Auth0.EventStreamCloudEventOrgConnectionAdded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventOrgConnectionAddedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventOrgConnectionAddedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
