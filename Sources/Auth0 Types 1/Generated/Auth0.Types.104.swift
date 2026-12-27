public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasswordComplexityOptions: Hashable, Sendable, JSON.Coded {
        public var minLength: Int64?

        public init(minLength: Int64? = nil) {
            self.minLength = minLength
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasswordHistoryOptions: Hashable, Sendable, JSON.Coded {
        public var enable: Bool
        public var size: Int64?

        public init(enable: Bool, size: Int64? = nil) {
            self.enable = enable
            self.size = size
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasswordNoPersonalInfoOptions: Hashable, Sendable, JSON.Coded {
        public var enable: Bool

        public init(enable: Bool) {
            self.enable = enable
        }
    }
}
