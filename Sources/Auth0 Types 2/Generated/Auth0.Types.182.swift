public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshTokenResourceServer: Hashable, Sendable, JSON.Coded {
        public var audience: String?
        public var scopes: String?
        @Rest
        public var additional: [String: JSON]

        public init(audience: String? = nil, scopes: String? = nil, additional: [String: JSON] = [:]) {
            self.audience = audience
            self.scopes = scopes
            self.additional = additional
        }
    }
}
