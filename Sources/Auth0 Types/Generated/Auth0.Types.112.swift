public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupRoleAssigned: Hashable, Sendable, JSON.Coded {
        public let event: Auth0.EventStreamCloudEventGroupRoleAssigned.Event
        public var data: Auth0.EventStreamCloudEventGroupRoleAssigned.Data

        @inline(never)
        public init(data: Auth0.EventStreamCloudEventGroupRoleAssigned.Data) {
            self.data = data
            self.event = .groupRoleAssigned
        }

        private init(event: Auth0.EventStreamCloudEventGroupRoleAssigned.Event, data: Auth0.EventStreamCloudEventGroupRoleAssigned.Data) {
            self.event = event
            self.data = data
        }
    }
}

extension Auth0.EventStreamCloudEventGroupRoleAssigned.Event {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventGroupRoleAssigned {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupRoleAssigned = "group.role.assigned"
    }
}

extension Auth0.EventStreamCloudEventGroupRoleAssigned {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var offset: String
        public var event: Auth0.EventStreamCloudEventGroupRoleAssignedCloudEvent

        @inline(never)
        public init(offset: String, event: Auth0.EventStreamCloudEventGroupRoleAssignedCloudEvent) {
            self.offset = offset
            self.event = event
        }
    }
}
