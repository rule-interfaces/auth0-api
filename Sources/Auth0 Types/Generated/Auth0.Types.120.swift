public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgGroupRoleAssigned: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventOrgGroupRoleAssigned.Event
        public var data: Auth0.EventStreamCloudEventOrgGroupRoleAssigned.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventOrgGroupRoleAssigned.Data) {
            self.data = data
            self.event = .organizationGroupRoleAssigned
        }

        private init(event: Auth0.EventStreamCloudEventOrgGroupRoleAssigned.Event, data: Auth0.EventStreamCloudEventOrgGroupRoleAssigned.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssigned.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssigned {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationGroupRoleAssigned = "organization.group.role.assigned"
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssigned {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventOrgGroupRoleAssignedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventOrgGroupRoleAssignedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
