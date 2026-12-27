public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupCreated: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventGroupCreated.Event
        public var data: Auth0.EventStreamCloudEventGroupCreated.Data

        public init(data: Auth0.EventStreamCloudEventGroupCreated.Data) {
            self.data = data
            self.event = .groupCreated
        }

        private init(event: Auth0.EventStreamCloudEventGroupCreated.Event, data: Auth0.EventStreamCloudEventGroupCreated.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventGroupCreated.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventGroupCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupCreated = "group.created"
    }
}

extension Auth0.EventStreamCloudEventGroupCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventGroupCreatedCloudEvent

        public init(offset: String, event: Auth0.EventStreamCloudEventGroupCreatedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
