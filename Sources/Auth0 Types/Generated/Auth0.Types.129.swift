public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserUpdated: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventUserUpdated.Event
        public var data: Auth0.EventStreamCloudEventUserUpdated.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventUserUpdated.Data) {
            self.data = data
            self.event = .userUpdated
        }

        private init(event: Auth0.EventStreamCloudEventUserUpdated.Event, data: Auth0.EventStreamCloudEventUserUpdated.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventUserUpdated.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventUserUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userUpdated = "user.updated"
    }
}

extension Auth0.EventStreamCloudEventUserUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventUserUpdatedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventUserUpdatedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
