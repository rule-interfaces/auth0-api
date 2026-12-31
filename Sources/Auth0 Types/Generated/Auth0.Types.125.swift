public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberRoleDeleted: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventOrgMemberRoleDeleted.Event
        public var data: Auth0.EventStreamCloudEventOrgMemberRoleDeleted.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventOrgMemberRoleDeleted.Data) {
            self.data = data
            self.event = .organizationMemberRoleDeleted
        }

        private init(event: Auth0.EventStreamCloudEventOrgMemberRoleDeleted.Event, data: Auth0.EventStreamCloudEventOrgMemberRoleDeleted.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventOrgMemberRoleDeleted.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgMemberRoleDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMemberRoleDeleted = "organization.member.role.deleted"
    }
}

extension Auth0.EventStreamCloudEventOrgMemberRoleDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventOrgMemberRoleDeletedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventOrgMemberRoleDeletedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
