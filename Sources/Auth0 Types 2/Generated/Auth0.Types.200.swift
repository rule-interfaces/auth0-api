public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAttributeProfileOidcMapping: Hashable, Sendable, JSON.Coded {
        public var mapping: String
        public var displayName: String?

        public init(mapping: String, displayName: String? = nil) {
            self.mapping = mapping
            self.displayName = displayName
        }
    }
}
