public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkAclAction: Hashable, Sendable, JSON.Coded {
        public var block: Bool?
        public var allow: Bool?
        public var log: Bool?
        public var redirect: Bool?
        public var redirectUri: String?

        public init(block: Bool? = nil, allow: Bool? = nil, log: Bool? = nil, redirect: Bool? = nil, redirectUri: String? = nil) {
            self.block = block
            self.allow = allow
            self.log = log
            self.redirect = redirect
            self.redirectUri = redirectUri
        }
    }
}
