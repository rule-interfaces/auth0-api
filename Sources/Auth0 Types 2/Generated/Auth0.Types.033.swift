public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormMessages: Hashable, Sendable, JSON.Coded {
        public var errors: [String: String]?
        public var custom: [String: String]?

        public init(errors: [String: String]? = nil, custom: [String: String]? = nil) {
            self.errors = errors
            self.custom = custom
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormLanguages: Hashable, Sendable, JSON.Coded {
        public var primary: String?
        public var `default`: String?

        public init(primary: String? = nil, default: String? = nil) {
            self.primary = primary
            self.`default` = `default`
        }
    }
}
