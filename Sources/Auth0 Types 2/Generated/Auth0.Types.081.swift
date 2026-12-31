public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerScope: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: String?

        public init(value: String, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}
