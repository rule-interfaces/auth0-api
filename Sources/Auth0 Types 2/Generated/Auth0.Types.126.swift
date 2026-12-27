public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOffsetOnlyMessage: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventOffsetOnlyMessage.Event
        public var data: Auth0.EventStreamCloudEventOffsetOnlyMessage.Data

        public init(data: Auth0.EventStreamCloudEventOffsetOnlyMessage.Data) {
            self.data = data
            self.event = .offsetOnly
        }

        private init(event: Auth0.EventStreamCloudEventOffsetOnlyMessage.Event, data: Auth0.EventStreamCloudEventOffsetOnlyMessage.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventOffsetOnlyMessage.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOffsetOnlyMessage {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case offsetOnly = "offset-only"
    }
}

extension Auth0.EventStreamCloudEventOffsetOnlyMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String

        public init(offset: String) {
            self.offset = offset
        }
    }
}
