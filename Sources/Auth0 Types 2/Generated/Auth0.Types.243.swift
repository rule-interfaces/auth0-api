public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionEmailVerifyEmailParamsRules: Hashable, Sendable, JSON.Coded {
        public var requireMxRecord: Bool?
        public var blockAliases: Bool?
        public var blockFreeEmails: Bool?
        public var blockDisposableEmails: Bool?
        public var blocklist: [String]?
        public var allowlist: [String]?

        public init(requireMxRecord: Bool? = nil, blockAliases: Bool? = nil, blockFreeEmails: Bool? = nil, blockDisposableEmails: Bool? = nil, blocklist: [String]? = nil, allowlist: [String]? = nil) {
            self.requireMxRecord = requireMxRecord
            self.blockAliases = blockAliases
            self.blockFreeEmails = blockFreeEmails
            self.blockDisposableEmails = blockDisposableEmails
            self.blocklist = blocklist
            self.allowlist = allowlist
        }
    }
}
