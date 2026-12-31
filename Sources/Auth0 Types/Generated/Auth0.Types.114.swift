public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupUpdated: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventGroupUpdated.Event
        public var data: Auth0.EventStreamCloudEventGroupUpdated.Data

        public init(data: Auth0.EventStreamCloudEventGroupUpdated.Data) {
            self.data = data
            self.event = .groupUpdated
        }

        private init(event: Auth0.EventStreamCloudEventGroupUpdated.Event, data: Auth0.EventStreamCloudEventGroupUpdated.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventGroupUpdated.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventGroupUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupUpdated = "group.updated"
    }
}

extension Auth0.EventStreamCloudEventGroupUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventGroupUpdatedCloudEvent

        public init(offset: String, event: Auth0.EventStreamCloudEventGroupUpdatedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
