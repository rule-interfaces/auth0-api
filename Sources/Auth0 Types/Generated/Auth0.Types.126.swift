public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgUpdated: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventOrgUpdated.Event
        public var data: Auth0.EventStreamCloudEventOrgUpdated.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventOrgUpdated.Data) {
            self.data = data
            self.event = .organizationUpdated
        }

        private init(event: Auth0.EventStreamCloudEventOrgUpdated.Event, data: Auth0.EventStreamCloudEventOrgUpdated.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventOrgUpdated.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUpdated = "organization.updated"
    }
}

extension Auth0.EventStreamCloudEventOrgUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventOrgUpdatedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventOrgUpdatedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
