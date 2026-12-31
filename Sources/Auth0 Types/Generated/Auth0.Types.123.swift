public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberDeleted: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventOrgMemberDeleted.Event
        public var data: Auth0.EventStreamCloudEventOrgMemberDeleted.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventOrgMemberDeleted.Data) {
            self.data = data
            self.event = .organizationMemberDeleted
        }

        private init(event: Auth0.EventStreamCloudEventOrgMemberDeleted.Event, data: Auth0.EventStreamCloudEventOrgMemberDeleted.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventOrgMemberDeleted.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgMemberDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMemberDeleted = "organization.member.deleted"
    }
}

extension Auth0.EventStreamCloudEventOrgMemberDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventOrgMemberDeletedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventOrgMemberDeletedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
