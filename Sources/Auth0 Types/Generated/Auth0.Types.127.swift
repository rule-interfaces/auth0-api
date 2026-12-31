public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserCreated: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventUserCreated.Event
        public var data: Auth0.EventStreamCloudEventUserCreated.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventUserCreated.Data) {
            self.data = data
            self.event = .userCreated
        }

        private init(event: Auth0.EventStreamCloudEventUserCreated.Event, data: Auth0.EventStreamCloudEventUserCreated.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventUserCreated.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventUserCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userCreated = "user.created"
    }
}

extension Auth0.EventStreamCloudEventUserCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventUserCreatedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventUserCreatedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
