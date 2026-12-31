public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventUserDeleted: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventUserDeleted.Event
        public var data: Auth0.EventStreamCloudEventUserDeleted.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventUserDeleted.Data) {
            self.data = data
            self.event = .userDeleted
        }

        private init(event: Auth0.EventStreamCloudEventUserDeleted.Event, data: Auth0.EventStreamCloudEventUserDeleted.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventUserDeleted.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventUserDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userDeleted = "user.deleted"
    }
}

extension Auth0.EventStreamCloudEventUserDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventUserDeletedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventUserDeletedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
