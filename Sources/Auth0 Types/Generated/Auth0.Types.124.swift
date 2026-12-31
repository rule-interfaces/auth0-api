public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberRoleAssigned: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventOrgMemberRoleAssigned.Event
        public var data: Auth0.EventStreamCloudEventOrgMemberRoleAssigned.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventOrgMemberRoleAssigned.Data) {
            self.data = data
            self.event = .organizationMemberRoleAssigned
        }

        private init(event: Auth0.EventStreamCloudEventOrgMemberRoleAssigned.Event, data: Auth0.EventStreamCloudEventOrgMemberRoleAssigned.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventOrgMemberRoleAssigned.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgMemberRoleAssigned {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMemberRoleAssigned = "organization.member.role.assigned"
    }
}

extension Auth0.EventStreamCloudEventOrgMemberRoleAssigned {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventOrgMemberRoleAssignedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventOrgMemberRoleAssignedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
