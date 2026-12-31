public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionUpdated: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventConnectionUpdated.Event
        public var data: Auth0.EventStreamCloudEventConnectionUpdated.Data

        public init(data: Auth0.EventStreamCloudEventConnectionUpdated.Data) {
            self.data = data
            self.event = .connectionUpdated
        }

        private init(event: Auth0.EventStreamCloudEventConnectionUpdated.Event, data: Auth0.EventStreamCloudEventConnectionUpdated.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdated.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventConnectionUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionUpdated = "connection.updated"
    }
}

extension Auth0.EventStreamCloudEventConnectionUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventConnectionUpdatedCloudEvent

        public init(offset: String, event: Auth0.EventStreamCloudEventConnectionUpdatedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
