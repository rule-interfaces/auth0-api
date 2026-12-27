public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimMappingItem: Hashable, Sendable, JSON.Coded {
        public var auth0: String?
        public var scim: String?
        @Rest
        public var additional: [String: JSON]

        public init(auth0: String? = nil, scim: String? = nil, additional: [String: JSON] = [:]) {
            self.auth0 = auth0
            self.scim = scim
            self.additional = additional
        }
    }
}
