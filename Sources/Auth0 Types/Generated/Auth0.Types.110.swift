public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupMemberAdded: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventGroupMemberAdded.Event
        public var data: Auth0.EventStreamCloudEventGroupMemberAdded.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventGroupMemberAdded.Data) {
            self.data = data
            self.event = .groupMemberAdded
        }

        private init(event: Auth0.EventStreamCloudEventGroupMemberAdded.Event, data: Auth0.EventStreamCloudEventGroupMemberAdded.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventGroupMemberAdded.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventGroupMemberAdded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupMemberAdded = "group.member.added"
    }
}

extension Auth0.EventStreamCloudEventGroupMemberAdded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventGroupMemberAddedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventGroupMemberAddedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
