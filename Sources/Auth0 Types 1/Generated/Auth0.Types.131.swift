public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasswordOptionsHistory: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var size: Int64?

        public init(active: Bool? = nil, size: Int64? = nil) {
            self.active = active
            self.size = size
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasswordOptionsProfileData: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var blockedFields: [String]?

        public init(active: Bool? = nil, blockedFields: [String]? = nil) {
            self.active = active
            self.blockedFields = blockedFields
        }
    }
}
