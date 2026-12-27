public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionCreated: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventConnectionCreated.Event
        public var data: Auth0.EventStreamCloudEventConnectionCreated.Data

        public init(data: Auth0.EventStreamCloudEventConnectionCreated.Data) {
            self.data = data
            self.event = .connectionCreated
        }

        private init(event: Auth0.EventStreamCloudEventConnectionCreated.Event, data: Auth0.EventStreamCloudEventConnectionCreated.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionCreated.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventConnectionCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionCreated = "connection.created"
    }
}

extension Auth0.EventStreamCloudEventConnectionCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventConnectionCreatedCloudEvent

        public init(offset: String, event: Auth0.EventStreamCloudEventConnectionCreatedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
