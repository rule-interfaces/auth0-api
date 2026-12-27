public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupDeleted: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventGroupDeleted.Event
        public var data: Auth0.EventStreamCloudEventGroupDeleted.Data

        public init(data: Auth0.EventStreamCloudEventGroupDeleted.Data) {
            self.data = data
            self.event = .groupDeleted
        }

        private init(event: Auth0.EventStreamCloudEventGroupDeleted.Event, data: Auth0.EventStreamCloudEventGroupDeleted.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventGroupDeleted.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventGroupDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupDeleted = "group.deleted"
    }
}

extension Auth0.EventStreamCloudEventGroupDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventGroupDeletedCloudEvent

        public init(offset: String, event: Auth0.EventStreamCloudEventGroupDeletedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
