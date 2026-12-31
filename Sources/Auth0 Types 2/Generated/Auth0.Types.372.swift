public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0.TypeValue
        public var connectionId: String
        public var externalId: String?

        public init(id: String, connectionId: String, externalId: String? = nil) {
            self.id = id
            self.connectionId = connectionId
            self.externalId = externalId
            self.type = .connection
        }

        private init(id: String, type: Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0.TypeValue, connectionId: String, externalId: String?) {
            self.id = id
            self.type = type
            self.connectionId = connectionId
            self.externalId = externalId
        }
    }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.EventStreamCloudEventOrgGroupRoleAssignedPreviousObjectGroup0 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connection
    }
}
