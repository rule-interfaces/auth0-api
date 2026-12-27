public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsernameAttributeIdentifier: Hashable, Sendable, JSON.Coded {
        public var active: Bool?

        public init(active: Bool? = nil) {
            self.active = active
        }
    }
}
