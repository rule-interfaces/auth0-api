public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRefreshTokensPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var tokens: [Auth0.RefreshTokenResponseContent]?
        public var next: String?
        @Rest
        public var additional: [String: JSON]

        public init(tokens: [Auth0.RefreshTokenResponseContent]? = nil, next: String? = nil, additional: [String: JSON] = [:]) {
            self.tokens = tokens
            self.next = next
            self.additional = additional
        }
    }
}
