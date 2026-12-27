public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberRoleAssignedObjectOrganization: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgMemberRoleAssignedObjectUser: Hashable, Sendable, JSON.Coded {
        public var userId: String
        @Rest
        public var additional: [String: JSON]

        public init(userId: String, additional: [String: JSON] = [:]) {
            self.userId = userId
            self.additional = additional
        }
    }
}
