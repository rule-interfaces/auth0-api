public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgGroupRoleDeleted: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventOrgGroupRoleDeleted.Event
        public var data: Auth0.EventStreamCloudEventOrgGroupRoleDeleted.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventOrgGroupRoleDeleted.Data) {
            self.data = data
            self.event = .organizationGroupRoleDeleted
        }

        private init(event: Auth0.EventStreamCloudEventOrgGroupRoleDeleted.Event, data: Auth0.EventStreamCloudEventOrgGroupRoleDeleted.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleDeleted.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationGroupRoleDeleted = "organization.group.role.deleted"
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventOrgGroupRoleDeletedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventOrgGroupRoleDeletedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
