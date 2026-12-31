public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGuardianFactorDuoSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var ikey: String?
        public var skey: String?
        public var host: String?

        public init(ikey: String? = nil, skey: String? = nil, host: String? = nil) {
            self.ikey = ikey
            self.skey = skey
            self.host = host
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetGuardianFactorDuoSettingsResponseContent: Hashable, Sendable, JSON.Coded {
        public var ikey: String?
        public var skey: String?
        public var host: String?

        public init(ikey: String? = nil, skey: String? = nil, host: String? = nil) {
            self.ikey = ikey
            self.skey = skey
            self.host = host
        }
    }
}
