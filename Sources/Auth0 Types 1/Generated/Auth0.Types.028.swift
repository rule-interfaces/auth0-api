public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionConnectedAccountsPurpose: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var crossAppAccess: Bool?
        public var allowMissingUserId: Bool?

        public init(active: Bool, crossAppAccess: Bool? = nil, allowMissingUserId: Bool? = nil) {
            self.active = active
            self.crossAppAccess = crossAppAccess
            self.allowMissingUserId = allowMissingUserId
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrossAppAccessRequestingApp: Hashable, Sendable, JSON.Coded {
        public var active: Bool

        public init(active: Bool) {
            self.active = active
        }
    }
}
