public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupMemberDeleted: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventGroupMemberDeleted.Event
        public var data: Auth0.EventStreamCloudEventGroupMemberDeleted.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventGroupMemberDeleted.Data) {
            self.data = data
            self.event = .groupMemberDeleted
        }

        private init(event: Auth0.EventStreamCloudEventGroupMemberDeleted.Event, data: Auth0.EventStreamCloudEventGroupMemberDeleted.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventGroupMemberDeleted.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventGroupMemberDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupMemberDeleted = "group.member.deleted"
    }
}

extension Auth0.EventStreamCloudEventGroupMemberDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventGroupMemberDeletedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventGroupMemberDeletedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
