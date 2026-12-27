public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2.TypeValue
        public var externalId: String?

        public init(id: String, externalId: String? = nil) {
            self.id = id
            self.externalId = externalId
            self.type = .tenant
        }

        private init(id: String, type: Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2.TypeValue, externalId: String?) {
            self.id = id
            self.type = type
            self.externalId = externalId
        }
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tenant
    }
}
