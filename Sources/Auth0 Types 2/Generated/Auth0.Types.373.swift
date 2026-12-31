public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1.TypeValue
        public var organizationId: String
        public var externalId: String?

        public init(id: String, organizationId: String, externalId: String? = nil) {
            self.id = id
            self.organizationId = organizationId
            self.externalId = externalId
            self.type = .organization
        }

        private init(id: String, type: Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1.TypeValue, organizationId: String, externalId: String?) {
            self.id = id
            self.type = type
            self.organizationId = organizationId
            self.externalId = externalId
        }
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup1 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}
