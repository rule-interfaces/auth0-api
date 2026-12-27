public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientOIDCBackchannelLogoutSessionMetadata: Hashable, Sendable, JSON.Coded {
        public var include: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(include: Bool? = nil, additional: [String: JSON] = [:]) {
            self.include = include
            self.additional = additional
        }
    }
}
