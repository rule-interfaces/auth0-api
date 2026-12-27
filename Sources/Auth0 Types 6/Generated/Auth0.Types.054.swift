public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateNetworkAclResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var description: String?
        public var active: Bool?
        public var priority: Double?
        public var rule: Auth0.NetworkAclRule?
        public var createdAt: String?
        public var updatedAt: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            description: String? = nil,
            active: Bool? = nil,
            priority: Double? = nil,
            rule: Auth0.NetworkAclRule? = nil,
            createdAt: String? = nil,
            updatedAt: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.description = description
            self.active = active
            self.priority = priority
            self.rule = rule
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.additional = additional
        }
    }
}
